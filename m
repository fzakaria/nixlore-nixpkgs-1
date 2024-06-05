From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tigerjython: init at 2.39
Date: Wed, 05 Jun 2024 10:02:19 +0000
Message-ID: <316431.c2149395972@nixpkgs.nixlore.dev>
In-Reply-To: <316431@nixpkgs.nixlore.dev>
References: <316431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316431#issuecomment-2149395972
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I realized that this problem is not that uncommon across nixpkgs,
and a good solution I found was using http://web.archive.org/ to cache a download link.


I did that here: http://web.archive.org/web/20240119124245/https://tigerjython.ch/user/pages/download/TigerJython.tar.gz

You'll have to generate another snapshot when there's a new release, but this is much easier to maintain than a custom git repo.
