From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mouse-actions: init at 0.4.4
Date: Thu, 02 Nov 2023 18:31:35 +0000
Message-ID: <265056.rc1380625526@nixpkgs.nixlore.dev>
In-Reply-To: <265056.r1711004325@nixpkgs.nixlore.dev>
References: <265056@nixpkgs.nixlore.dev> <265056.r1711004325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265056#discussion_r1380625526
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/mouse-actions/default.nix b/pkgs/tools/inputmethods/mouse-actions/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "mouse-actions";
> +  version = "0.4.4";
> +
> +  src = fetchFromGitHub {
> +    owner = "jersou";
> +    repo = "mouse-actions";
> +    rev = "v0.4.4";

```suggestion
    rev = "v${version}";
```
