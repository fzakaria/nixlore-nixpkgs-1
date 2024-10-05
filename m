From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ktor-cli: init at 0.2.1
Date: Sat, 05 Oct 2024 15:52:32 +0000
Message-ID: <346007.rc1788637102@nixpkgs.nixlore.dev>
In-Reply-To: <346007.rc1785301817@nixpkgs.nixlore.dev>
References: <346007@nixpkgs.nixlore.dev> <346007.rc1785301817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346007#discussion_r1788637102
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kt/ktor-cli/package.nix b/pkgs/by-name/kt/ktor-cli/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +buildGoModule rec {
> +  pname = "ktor-cli";
> +  version = "0.2.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "ktorio";
> +    repo = "ktor-cli";
> +    rev = "refs/tags/${version}";

No, using refs/tags/ is actually more correct.
