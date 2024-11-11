From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.sqlite_fdw: init at 2.4.0
Date: Mon, 11 Nov 2024 13:58:43 +0000
Message-ID: <350353.r2427361869@nixpkgs.nixlore.dev>
In-Reply-To: <350353@nixpkgs.nixlore.dev>
References: <350353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350353#pullrequestreview-2427361869
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> Then remove the whole install phase, this should work out of the box

Also replace `stdenv.mkDerivation` with `buildPostgresqlExtension`.

Blocking to make sure nobody merges it before.
