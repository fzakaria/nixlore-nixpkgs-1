From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.edge-tts: init at 7.0.0
Date: Sun, 02 Mar 2025 14:16:35 +0000
Message-ID: <363824.rc1976638941@nixpkgs.nixlore.dev>
In-Reply-To: <363824.patch.9a4b8ac4d79e@nixpkgs.nixlore.dev>
References: <363824@nixpkgs.nixlore.dev> <363824.patch.9a4b8ac4d79e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363824#discussion_r1976638941
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/edge-tts/default.nix b/pkgs/development/python-modules/edge-tts/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "rany2";
> +    repo = "edge-tts";
> +    tag = version;
> +    hash = "sha256-TwBSEePVFYTvdueunTrFtZd96tp2P/he7+1cmIk2dy8=";
> +  };
> +
> +  propagatedBuildInputs = [

```suggestion
  dependencies = [
```
You may also need `build-system = [ setuptools ];`
