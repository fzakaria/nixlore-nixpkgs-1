From: "zebreus" <zebreus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hn-text: init at 0.1.4
Date: Mon, 03 Jun 2024 15:21:54 +0000
Message-ID: <316883.rc1624645147@nixpkgs.nixlore.dev>
In-Reply-To: <316883.patch.069a42726adc@nixpkgs.nixlore.dev>
References: <316883@nixpkgs.nixlore.dev> <316883.patch.069a42726adc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316883#discussion_r1624645147
X-GitHub-Login: zebreus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hn/hn-text/package.nix b/pkgs/by-name/hn/hn-text/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +  ];
> +
> +  meta = {
> +    description = "A text-first HN client";

The preference is to avoid use of indeterminate articles at the beginning of the description and use proper capitalisation. You could also use the first sentence from the Readme instead. That way the description contains the word hacker and news, which makes the package more findable.

```suggestion
    description = "Fast, easy-to-use and distraction-free Hacker News terminal client";
```
