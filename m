From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gpth: init at 3.4.3
Date: Fri, 04 Jul 2025 04:39:49 +0000
Message-ID: <414078.rc2184344877@nixpkgs.nixlore.dev>
In-Reply-To: <414078.patch.2019406ea476@nixpkgs.nixlore.dev>
References: <414078@nixpkgs.nixlore.dev> <414078.patch.2019406ea476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414078#discussion_r2184344877
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gp/gpth/package.nix b/pkgs/by-name/gp/gpth/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +buildDartApplication rec {
> +  pname = "gpth";
> +  version = "v3.4.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "TheLastGimbus";
> +    repo = "GooglePhotosTakeoutHelper";
> +    tag = version;

```suggestion
    tag = "v${version}";
```
