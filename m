From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.omnigres: 0-unstable-2025-05-16 -> pg_yregress/v0.3.0-unstable-2025-06-03
Date: Sun, 25 May 2025 13:59:34 +0000
Message-ID: <410685.c2907843371@nixpkgs.nixlore.dev>
In-Reply-To: <410685@nixpkgs.nixlore.dev>
References: <410685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410685#issuecomment-2907843371
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are the configs supposed to go on nixpkgs or in r-ryantm's repo?

nixpkgs. More details here: https://wiki.nixos.org/wiki/Nixpkgs/Update_Scripts

We can either disable or use the unstable-git-updater - I think that's the two sane options.

> Auto PRs like these are ok from time to time, as long as they obey a certain standard.

Yes - and pinning a "random" tag like this is not ;)
