From: "loicreynier" <loicreynier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pdfrw2: init at 0.5.0
Date: Fri, 19 Jan 2024 14:00:28 +0000
Message-ID: <264615.rc1459054804@nixpkgs.nixlore.dev>
In-Reply-To: <264615.rc1457931868@nixpkgs.nixlore.dev>
References: <264615@nixpkgs.nixlore.dev> <264615.rc1457931868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264615#discussion_r1459054804
X-GitHub-Login: loicreynier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pdfrw2/default.nix b/pkgs/development/python-modules/pdfrw2/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  pname = "pdfrw2";
> +  version = "0.5.0";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-5qnMq4Pnaaeov+Lb3fD0ndfr5SAy6SlXTwG7v6IZce0=";
> +  };
> +

Oh sorry you're right, it should be fixed now.
