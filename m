From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] signal-desktop: replace unlicensed Apple emoji
Date: Sun, 25 Aug 2024 07:23:53 +0000
Message-ID: <337161.rc1730272813@nixpkgs.nixlore.dev>
In-Reply-To: <337161.patch.98648422e8a3@nixpkgs.nixlore.dev>
References: <337161@nixpkgs.nixlore.dev> <337161.patch.98648422e8a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337161#discussion_r1730272813
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/signal-desktop/copy-noto-emoji.py b/pkgs/applications/networking/instant-messengers/signal-desktop/copy-noto-emoji.py
> @@ -0,0 +1,115 @@
> [...]
> +    return "_".join(
> +        f"{ord(scalar_value):04x}"
> +        for scalar_value in emoji
> +        if scalar_value != "\ufe0f"
> +    )
> +
> +
> +def emoji_to_emoji_data_name(emoji):

```suggestion
def emoji_to_emoji_data_name(emoji: str) -> str:
```
