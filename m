From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vatprism: init at 0.3.5
Date: Fri, 26 Jul 2024 04:39:46 +0000
Message-ID: <329794.rc1692503206@nixpkgs.nixlore.dev>
In-Reply-To: <329794.patch.532a0e5a1b65@nixpkgs.nixlore.dev>
References: <329794@nixpkgs.nixlore.dev> <329794.patch.532a0e5a1b65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329794#discussion_r1692503206
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vatprism/package.nix b/pkgs/by-name/va/vatprism/package.nix
> @@ -0,0 +1,98 @@
> [...]
> +in
> +maven.buildMavenPackage rec {
> +  pname = "vatprism";
> +  version = "0.3.5";
> +  src = fetchFromGitHub {
> +    owner = "marvk";
> +    repo = pname;
> +    rev = "v${version}";

```suggestion
    rev = "refs/tags/v${version}";
```
