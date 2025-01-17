From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] refinery-cli: update time crate
Date: Fri, 17 Jan 2025 15:16:48 +0000
Message-ID: <373814.rc1920342358@nixpkgs.nixlore.dev>
In-Reply-To: <373814.patch.cc6b7b484200@nixpkgs.nixlore.dev>
References: <373814@nixpkgs.nixlore.dev> <373814.patch.cc6b7b484200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373814#discussion_r1920342358
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/refinery-cli/time-crate.patch b/pkgs/by-name/re/refinery-cli/time-crate.patch
> @@ -0,0 +1,83 @@
> [...]
> +--- a/Cargo.lock
> ++++ b/Cargo.lock
> +@@ -460,9 +460,12 @@ dependencies = [
> +
> + [[package]]
> + name = "deranged"
> +-version = "0.3.8"
> ++version = "0.3.11"

Not sure why this updated, but I guess it can't hurt…
