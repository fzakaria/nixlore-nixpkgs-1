From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] amulet-map-editor: init at 0.10.44
Date: Fri, 09 May 2025 11:45:50 +0000
Message-ID: <405548.rc2081502247@nixpkgs.nixlore.dev>
In-Reply-To: <405548.r2828003785@nixpkgs.nixlore.dev>
References: <405548@nixpkgs.nixlore.dev> <405548.r2828003785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405548#discussion_r2081502247
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amulet-map-editor/default.nix b/pkgs/by-name/am/amulet-map-editor/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +}:
> +let
> +  pname = "amulet-map-editor";
> +  version = "0.10.42";
> +in
> +python3.pkgs.buildPythonApplication {
> +  inherit pname version;
> +  format = "pyproject";

The newer attribute is set pyproject is the fillowing:
```suggestion
  pyproject = true;
```
