From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.textblob: init at 0.18.0
Date: Sun, 24 Nov 2024 09:37:24 +0000
Message-ID: <334134.rc1855405991@nixpkgs.nixlore.dev>
In-Reply-To: <334134.rc1855226001@nixpkgs.nixlore.dev>
References: <334134@nixpkgs.nixlore.dev> <334134.rc1855226001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334134#discussion_r1855405991
X-GitHub-Login: FliegendeWurst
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

Yes, you need to make a new PR
