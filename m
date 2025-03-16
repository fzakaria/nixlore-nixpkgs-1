From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] python3Packages.posting: init at 2.5.4
Date: Sun, 16 Mar 2025 10:09:06 +0000
Message-ID: <381460.rc1997548929@nixpkgs.nixlore.dev>
In-Reply-To: <381460.patch.138cb1988e0e@nixpkgs.nixlore.dev>
References: <381460@nixpkgs.nixlore.dev> <381460.patch.138cb1988e0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381460#discussion_r1997548929
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/posting/default.nix b/pkgs/development/python-modules/posting/default.nix
> @@ -0,0 +1,130 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "posting";
> +  version = "2.5.4";
> +
> +  src = fetchFromGitHub {
> +    owner = "darrenburns";
> +    repo = "posting";
> +    rev = version;

```suggestion
    tag = version;
```
Is the new preferred method to fetch a tag
