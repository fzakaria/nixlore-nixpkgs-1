From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.python-troveclient: init at 7.0.0
Date: Tue, 03 Sep 2024 18:45:37 +0000
Message-ID: <339315.rc1742518024@nixpkgs.nixlore.dev>
In-Reply-To: <339315.patch.6848dad99396@nixpkgs.nixlore.dev>
References: <339315@nixpkgs.nixlore.dev> <339315.patch.6848dad99396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339315#discussion_r1742518024
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-troveclient/default.nix b/pkgs/development/python-modules/python-troveclient/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +  dependencies = [
> +    keystoneauth1
> +    osc-lib
> +    oslo-i18n
> +    oslo-utils
> +    prettytable
> +    python-mistralclient
> +    python-openstackclient

Note for reviewers: I cannot add `python-troveclient` to `openstackclient-full` (python-openstackclient) otherwise it would cause an infinite recursion issue.
