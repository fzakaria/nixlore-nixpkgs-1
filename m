From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.azure-mgmt-media: remove msrestazure dependency
Date: Thu, 05 Dec 2024 19:33:56 +0000
Message-ID: <362148.rc1871972462@nixpkgs.nixlore.dev>
In-Reply-To: <362148.rc1871961194@nixpkgs.nixlore.dev>
References: <362148@nixpkgs.nixlore.dev> <362148.rc1871961194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362148#discussion_r1871972462
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/azure-mgmt-media/default.nix b/pkgs/development/python-modules/azure-mgmt-media/default.nix
> @@ -2,29 +2,27 @@
> [...]
> -  propagatedBuildInputs = [
> +  build-system = [ setuptools ];
> +
> +  dependencies = [
>      msrest
> -    msrestazure
>      azure-common
>      azure-mgmt-core

Should I re-add the `pythonOlder` check then?
