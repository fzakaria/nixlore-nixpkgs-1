From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pd-else: init at 1.0-rc13
Date: Mon, 02 Jun 2025 01:18:28 +0000
Message-ID: <413095.rc2119815547@nixpkgs.nixlore.dev>
In-Reply-To: <413095.patch.72e4f67a3811@nixpkgs.nixlore.dev>
References: <413095@nixpkgs.nixlore.dev> <413095.patch.72e4f67a3811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413095#discussion_r2119815547
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pd-else/package.nix b/pkgs/by-name/pd/pd-else/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "pd-else";
> +  version = "1.0-beta";
> +
> +  src = fetchFromGitHub {
> +    owner = "porres";
> +    repo = "pd-else";
> +    rev = "master";

Pin `rev` to a specific commit or tag matching the 1.0-beta release instead of using 'master' to ensure reproducible builds.
```suggestion
    rev = "1.0-beta";
```
