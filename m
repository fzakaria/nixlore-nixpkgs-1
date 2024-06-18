From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nuv: init at 3.0.1-beta.2405292059
Date: Tue, 18 Jun 2024 13:20:02 +0000
Message-ID: <316731.rc1644456426@nixpkgs.nixlore.dev>
In-Reply-To: <316731.patch.38649d653654@nixpkgs.nixlore.dev>
References: <316731@nixpkgs.nixlore.dev> <316731.patch.38649d653654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316731#discussion_r1644456426
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nu/nuv/tests.nix b/pkgs/by-name/nu/nuv/tests.nix
> @@ -0,0 +1,17 @@
> +{ runCommand, nuv, pname, version }:

`pname` does not seem to be used in the test. Maybe you could remove it, and inline it in the `buildGoModule` invocation in `package.nix`?
