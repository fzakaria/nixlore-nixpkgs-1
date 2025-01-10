From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parseable: init at 1.7.1
Date: Fri, 10 Jan 2025 17:09:38 +0000
Message-ID: <372346.rc1910676472@nixpkgs.nixlore.dev>
In-Reply-To: <372346.patch.3ee5dbcd66bd@nixpkgs.nixlore.dev>
References: <372346@nixpkgs.nixlore.dev> <372346.patch.3ee5dbcd66bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372346#discussion_r1910676472
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/parseable/package.nix b/pkgs/by-name/pa/parseable/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  pname = "parseable";
> +  version = "1.7.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "parseablehq";
> +    repo = "parseable";
> +    tag = "v${version}";
> +    sha256 = "sha256-Uoejniv6hUpxTZ6gosP+LHTo4FD+o1AlUEWopdpz5M0=";

```suggestion
    hash = "sha256-Uoejniv6hUpxTZ6gosP+LHTo4FD+o1AlUEWopdpz5M0=";
```
