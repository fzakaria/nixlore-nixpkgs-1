From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] microsoft-edge: 119.0.2151.44 -> 119.0.2151.72
Date: Mon, 27 Nov 2023 06:04:32 +0000
Message-ID: <270331.rc1405651620@nixpkgs.nixlore.dev>
In-Reply-To: <270331@nixpkgs.nixlore.dev>
References: <270331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270331#discussion_r1405651620
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/microsoft-edge/default.nix b/pkgs/applications/networking/browsers/microsoft-edge/default.nix
> @@ -1,20 +1,20 @@
>  {
>    stable = import ./browser.nix {
>      channel = "stable";
> -    version = "119.0.2151.44";
> +    version = "119.0.2151.72";
>      revision = "1";
> -    sha256 = "sha256-QY9Dk4tcpuNJGVcAcaIaVXAT95K87rK7ZQo7COMDpVU=";
> +    sha256 = "sha256-thBx/+6thNXXKppA11IOG5EiMx7pA9FA3vSkwa9+F0o=";

```suggestion
    hash = "sha256-thBx/+6thNXXKppA11IOG5EiMx7pA9FA3vSkwa9+F0o=";
```

you will also need to modify ./browser.nix
