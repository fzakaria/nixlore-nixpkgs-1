From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pshash: init at 0.1.14.6
Date: Sat, 11 Jan 2025 19:46:26 +0000
Message-ID: <371852.rc1912192764@nixpkgs.nixlore.dev>
In-Reply-To: <371852.patch.68937e3e06ec@nixpkgs.nixlore.dev>
References: <371852@nixpkgs.nixlore.dev> <371852.patch.68937e3e06ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371852#discussion_r1912192764
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ps/pshash/package.nix b/pkgs/by-name/ps/pshash/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +}:
> +stdenv.mkDerivation {
> +  pname = "pshash";
> +  version = "0.1.11.0";
> +  src = fetchFromGitHub {
> +    owner = "thornoar";
> +    repo = "pshash";
> +    rev = "c671983699a3016793d78048fa72cc2557d101c2";

```suggestion
    tag = version;
```
Can you tag releases upstream? Would make updating easier. Maybe also use semver
