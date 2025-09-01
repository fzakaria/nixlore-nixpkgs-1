From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python313Packages.django: 4.2.x -> 5.2.x (bugfixes)
Date: Mon, 01 Sep 2025 11:36:57 +0000
Message-ID: <396590.rc2313713171@nixpkgs.nixlore.dev>
In-Reply-To: <396590.patch.08276b73ca1c@nixpkgs.nixlore.dev>
References: <396590@nixpkgs.nixlore.dev> <396590.patch.08276b73ca1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396590#discussion_r2313713171
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-jinja/default.nix b/pkgs/development/python-modules/django-jinja/default.nix
> @@ -3,37 +3,61 @@
> [...]
>      repo = "django-jinja";
>      tag = version;
>      hash = "sha256-0gkv9xinHux8TRiNBLl/JgcimXU3CzysxzGR2jn7OZ4=";
>    };
>  
> +  build-system = [ setuptools ];
> +
>    propagatedBuildInputs = [

```suggestion
  dependencies = [
```
