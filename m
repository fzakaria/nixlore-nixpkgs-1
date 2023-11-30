From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pylint: 2.17.5 -> 3.0.1, python311Packages.astroid: 2.15.6 -> 3.0.1, nbqa: 1.7.0 -> 1.7.1
Date: Thu, 30 Nov 2023 07:30:07 +0000
Message-ID: <269847.c1833241768@nixpkgs.nixlore.dev>
In-Reply-To: <269847@nixpkgs.nixlore.dev>
References: <269847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269847#issuecomment-1833241768
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This will cause a mass rebuild, so please change the target to staging.

You are right. I didn't expect that many rebuilds.
If I rebase my branch on staging and force push, this will ping a massive amount of person right ?
Do I need to open a separate PR and close this one ?
