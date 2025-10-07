From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onionprobe: init at 1.4.0
Date: Tue, 07 Oct 2025 09:13:49 +0000
Message-ID: <418360.rc2409956540@nixpkgs.nixlore.dev>
In-Reply-To: <418360.patch.3326b5ccce30@nixpkgs.nixlore.dev>
References: <418360@nixpkgs.nixlore.dev> <418360.patch.3326b5ccce30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418360#discussion_r2409956540
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onionprobe/package.nix b/pkgs/by-name/on/onionprobe/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  format = "wheel";
> +  src = fetchPypi {
> +    inherit pname version format;
> +    sha256 = "sha256-3MiumgSVZaEqcJOSKVo0yDqvmzWjir0m4UMn7w6zouk=";
> +    python = "py3";
> +    dist = "py3";
> +  };

```suggestion
  pyproject = true;

  src = fetchPypi {
    inherit pname version;
    sha256 = "sha256-rjExMm1mkoeRiv+aNuC6Ieo0/X5sbsjuSiAHcnQxjFo=";
  };

```
This builds for me.
