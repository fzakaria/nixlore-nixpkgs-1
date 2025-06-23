From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ansible: add maintainer HarisDotParis
Date: Mon, 23 Jun 2025 16:39:41 +0000
Message-ID: <419319.rc2162036231@nixpkgs.nixlore.dev>
In-Reply-To: <419319.patch.751310ef9c3c@nixpkgs.nixlore.dev>
References: <419319@nixpkgs.nixlore.dev> <419319.patch.751310ef9c3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419319#discussion_r2162036231
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ansible/core.nix b/pkgs/development/python-modules/ansible/core.nix
> @@ -105,6 +105,8 @@ buildPythonPackage rec {
>      description = "Radically simple IT automation";
>      homepage = "https://www.ansible.com";
>      license = licenses.gpl3Plus;
> -    maintainers = [ ];
> +    maintainers = [

```suggestion
    maintainers = with lib.maintainers; [
```

The following change should unbreak eval (Also for the other file).
