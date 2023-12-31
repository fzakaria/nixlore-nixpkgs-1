From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] termineter: init at 1.0.4
Date: Sun, 31 Dec 2023 11:09:41 +0000
Message-ID: <277125.rc1438865824@nixpkgs.nixlore.dev>
In-Reply-To: <277125.patch.51b08120a27a@nixpkgs.nixlore.dev>
References: <277125@nixpkgs.nixlore.dev> <277125.patch.51b08120a27a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277125#discussion_r1438865824
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/termineter/package.nix b/pkgs/by-name/te/termineter/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    tabulate
> +    termcolor
> +    setuptools
> +  ];
> +
> +  meta = with lib; {
> +    description = "Smart Meter Security Testing Framework";
> +    homepage = "https://code.google.com/p/termineter";

Google Code was decommissioned years ago :wink: 

```suggestion
    homepage = "https://github.com/rsmusllp/termineter";
```
