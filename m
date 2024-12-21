From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] goshs: init at 1.0.2
Date: Sat, 21 Dec 2024 18:30:14 +0000
Message-ID: <366872.rc1894668841@nixpkgs.nixlore.dev>
In-Reply-To: <366872.patch.8cfac770ffd3@nixpkgs.nixlore.dev>
References: <366872@nixpkgs.nixlore.dev> <366872.patch.8cfac770ffd3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366872#discussion_r1894668841
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/goshs/package.nix b/pkgs/by-name/go/goshs/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +  ];
> +
> +  meta = with lib; {
> +    description = "A SimpleHTTPServer written in Go, enhanced with features and with a nice design";

```suggestion
    description = "Simple, yet feature-rich web server written in Go";
```
Suggest not mentioning `SimpleHTTPServer` since it's not available in Python 3. Optionally include the keyword in a [`longDescription`](https://github.com/NixOS/nixpkgs/blob/1c6e20d41d6a9c1d737945962160e8571df55daa/pkgs/by-name/sw/swego/package.nix#L32-L35)
