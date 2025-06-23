From: "HarisDotParis" <HarisDotParis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ansible: add maintainer HarisDotParis
Date: Mon, 23 Jun 2025 22:34:11 +0000
Message-ID: <419319.rc2162628720@nixpkgs.nixlore.dev>
In-Reply-To: <419319.rc2162036231@nixpkgs.nixlore.dev>
References: <419319@nixpkgs.nixlore.dev> <419319.rc2162036231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419319#discussion_r2162628720
X-GitHub-Login: HarisDotParis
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

Thank you for your response, I've seen the issue and fixed it independently, thus I looked up other pkgs and used only `with maintainers;` – I hope this is ok.
