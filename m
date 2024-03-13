From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] portablemc: init at 4.3.0
Date: Wed, 13 Mar 2024 18:22:33 +0000
Message-ID: <295652.rc1523725552@nixpkgs.nixlore.dev>
In-Reply-To: <295652.rc1523722347@nixpkgs.nixlore.dev>
References: <295652@nixpkgs.nixlore.dev> <295652.rc1523722347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295652#discussion_r1523725552
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/portablemc/use-local-java.patch b/pkgs/by-name/po/portablemc/use-local-java.patch
> @@ -0,0 +1,12 @@
> +diff --git a/portablemc/standard.py b/portablemc/standard.py

Nice catch, I'll remove it
