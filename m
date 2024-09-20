From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_switch-to-configuration-ng:_update_rust-ini_to_?= =?utf-8?q?support_multi-line_INI=E2=80=A6?=
Date: Fri, 20 Sep 2024 01:20:17 +0000
Message-ID: <343145.rc1767796725@nixpkgs.nixlore.dev>
In-Reply-To: <343145.rc1767795113@nixpkgs.nixlore.dev>
References: <343145@nixpkgs.nixlore.dev> <343145.rc1767795113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343145#discussion_r1767796725
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/switch-to-configuration-ng/src/Cargo.toml b/pkgs/by-name/sw/switch-to-configuration-ng/src/Cargo.toml
> @@ -12,7 +12,9 @@ glob = "0.3.1"
>  log = "0.4.21"
>  nix = { version = "0.28.0", features = ["fs", "signal"] }
>  regex = "1.10.4"
> -rust-ini = "0.21.0"
> +rust-ini = { git = "https://github.com/jmbaur/rust-ini", branch = "multi-line", features = [
> +  "inline-comment",
> +] }

That's the goal. I plan on PR'ing it soon. The "inline-comment" feature is actually a feature unrelated to my work, but we need it anyways.
