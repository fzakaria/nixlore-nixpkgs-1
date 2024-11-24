From: "idlip" <idlip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.textblob: init at 0.18.0
Date: Sun, 24 Nov 2024 08:30:50 +0000
Message-ID: <334134.rc1855394162@nixpkgs.nixlore.dev>
In-Reply-To: <334134.rc1855226001@nixpkgs.nixlore.dev>
References: <334134@nixpkgs.nixlore.dev> <334134.rc1855226001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334134#discussion_r1855394162
X-GitHub-Login: idlip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/textblob/default.nix b/pkgs/development/python-modules/textblob/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  dependencies = [ nltk ];
> +
> +  doCheck = true;
> +
> +  pythonImportsCheck = [ "textblob" ];
> +
> +  meta = with lib; {

I have made the changes, should I make new pr for it? or is there other way?
