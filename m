From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] csvtk: init at 0.30.0
Date: Wed, 24 Jul 2024 11:41:15 +0000
Message-ID: <328866.r2196471625@nixpkgs.nixlore.dev>
In-Reply-To: <328866@nixpkgs.nixlore.dev>
References: <328866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328866#pullrequestreview-2196471625
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks for packaging this!

Diff looks good to me;
Quickly tested successfully with:

```fish
curl https://jsvine.github.io/intro-to-visidata/_downloads/a61d9b28e9a942e1254bffeb8289a447/faa-wildlife-strikes.csv |
  nix run \
    "github:NixOS/nixpkgs?rev=6f4c5400914bb10ae8c1f971873449a541a9e516#csvtk" \
	-- summary -f ATYPE:countuniq
```

Reviewed-by: pacien <pacien@users.noreply.github.com>
