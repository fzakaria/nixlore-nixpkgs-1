From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] home-assistant-custom-components: add a bunch of stuff
Date: Sun, 07 Apr 2024 09:48:56 +0000
Message-ID: <302272.rc1554886299@nixpkgs.nixlore.dev>
In-Reply-To: <302272.patch.bb9b157eb7d8@nixpkgs.nixlore.dev>
References: <302272@nixpkgs.nixlore.dev> <302272.patch.bb9b157eb7d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302272#discussion_r1554886299
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/midea-beautiful-air/default.nix b/pkgs/development/python-modules/midea-beautiful-air/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "nbogojevic";
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-1IOv9K8f69iRpYaCx3k0smVrCKPmDxlT/1uVoTyvIjU=";
> +  };
> +
> +  propagatedBuildInputs = [

```suggestion
  dependencies = [
```

PEP517 lingo
