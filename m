From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] annotator: init at 1.2.1
Date: Tue, 19 Dec 2023 13:15:47 +0000
Message-ID: <275407.rc1431390225@nixpkgs.nixlore.dev>
In-Reply-To: <275407.patch.6ac9b874e678@nixpkgs.nixlore.dev>
References: <275407@nixpkgs.nixlore.dev> <275407.patch.6ac9b874e678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275407#discussion_r1431390225
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/annotator/package.nix b/pkgs/by-name/an/annotator/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "annotator";
> +  version = "1.2.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "phase1geo";
> +    repo = pname;

```suggestion
    repo = "annotator";
```
