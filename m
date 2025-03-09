From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] statping-ng: init at 0.92.0
Date: Sun, 09 Mar 2025 12:40:05 +0000
Message-ID: <371906.rc1986312819@nixpkgs.nixlore.dev>
In-Reply-To: <371906.patch.24c2ce0e33ce@nixpkgs.nixlore.dev>
References: <371906@nixpkgs.nixlore.dev> <371906.patch.24c2ce0e33ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371906#discussion_r1986312819
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/statping-ng/package.nix b/pkgs/by-name/st/statping-ng/package.nix
> @@ -0,0 +1,151 @@
> [...]
> +  jq,
> +}:
> +
> +buildGoModule rec {
> +
> +  pname = "statping-ng";
> +  version = "0.91.0";
> +  src = fetchFromGitHub {

```suggestion
buildGoModule rec {
  pname = "statping-ng";
  version = "0.91.0";
  
  src = fetchFromGitHub {
```
