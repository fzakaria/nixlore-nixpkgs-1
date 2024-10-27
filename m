From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dmenu-rs: refactor to add variant with enabled plugins
Date: Sun, 27 Oct 2024 21:00:34 +0000
Message-ID: <333837.rc1818181681@nixpkgs.nixlore.dev>
In-Reply-To: <333837.patch.79dd55af660f@nixpkgs.nixlore.dev>
References: <333837@nixpkgs.nixlore.dev> <333837.patch.79dd55af660f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333837#discussion_r1818181681
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dm/dmenu-rs/package.nix b/pkgs/by-name/dm/dmenu-rs/package.nix
> @@ -0,0 +1,109 @@
> [...]
> +  # Running make test requires an X11 server. It also runs dmenu, which then
> +  # hangs on user input. It was too hard to figure out how to run these tests
> +  # deterministically. See the original PR for some discussion on this.
> +  doCheck = false;
> +
> +  meta = {
> +    description =
> +      "A pixel perfect port of dmenu, rewritten in Rust with extensive plugin support"

```suggestion
      "Pixel perfect port of dmenu, rewritten in Rust with extensive plugin support"
```
