From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.sqlite_fdw: 2.4.0 -> 2.5.0
Date: Wed, 11 Dec 2024 22:24:16 +0000
Message-ID: <364337.r2497153847@nixpkgs.nixlore.dev>
In-Reply-To: <364337@nixpkgs.nixlore.dev>
References: <364337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364337#pullrequestreview-2497153847
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

looks good, I also checked that basic functionality (loading the extension, attaching a sqlite database, importing the schema and selecting stuff from it) works with my postgres 14 server.

Reviewed-by: apfelkuchen6 <apfelkuchen6@users.noreply.github.com>
