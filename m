From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Nextcloud with parameter "dbtableprefix"
Date: Mon, 24 Jun 2024 08:44:56 +0000
Message-ID: <320381.c2185944820@nixpkgs.nixlore.dev>
In-Reply-To: <320381@nixpkgs.nixlore.dev>
References: <320381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320381#issuecomment-2185944820
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My observation is that the `dbtableprefix` should already be in `config.php` because nextcloud explicitly writes that into this file on install. Please check if that's the case and if so, you can just remove the `dbtableprefix` option from your system config as explained in the warning.

The suggestion to add it on your own is mostly there because I'm not sure if that's the case in all installations and I wanted to make sure people don't break their setup over this.
