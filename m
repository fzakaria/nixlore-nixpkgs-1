From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] multivnc: init at 2.8.1
Date: Wed, 06 Nov 2024 01:47:27 +0000
Message-ID: <353877.rc1830288356@nixpkgs.nixlore.dev>
In-Reply-To: <353877.patch.c387142f8cf2@nixpkgs.nixlore.dev>
References: <353877@nixpkgs.nixlore.dev> <353877.patch.c387142f8cf2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353877#discussion_r1830288356
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/multivnc/package.nix b/pkgs/by-name/mu/multivnc/package.nix
> @@ -0,0 +1,97 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "bk138";
> +    repo = "multivnc";
> +    rev = "89225243412f43ba2903ffeda98af7fe1f8f4975";
> +    hash = "sha256-qdF6nUSGaTphoe6T3gTAJTSQwvu+v/g8xfYobFBmGsI=";
> +    fetchSubmodules = true;
> +  };
> +  patches = [

Just looks better:

```suggestion
  version = "2.8.1";

  src = fetchFromGitHub {
    owner = "bk138";
    repo = "multivnc";
    rev = "89225243412f43ba2903ffeda98af7fe1f8f4975";
    hash = "sha256-qdF6nUSGaTphoe6T3gTAJTSQwvu+v/g8xfYobFBmGsI=";
    fetchSubmodules = true;
  };

  patches = [
```
