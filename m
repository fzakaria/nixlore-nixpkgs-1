From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bato: init at 0.1.7
Date: Fri, 16 Aug 2024 22:15:38 +0000
Message-ID: <335246.rc1720399695@nixpkgs.nixlore.dev>
In-Reply-To: <335246.patch.c39e28cef834@nixpkgs.nixlore.dev>
References: <335246@nixpkgs.nixlore.dev> <335246.patch.c39e28cef834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335246#discussion_r1720399695
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bato/package.nix b/pkgs/by-name/ba/bato/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  buildInputs = with pkgs; [ libnotify ];
> +
> +  meta = with lib; {
> +    description = "Small program to send battery notifications";
> +    homepage = "https://github.com/doums/bato";
> +    changelog = "https://github.com/doums/bato/releases/tag/v0.1.7";
> +    license = with licenses; [ mpl20 ];

```suggestion
    license = with lib.licenses; [ mpl20 ];
```
