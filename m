From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Revert "python3Packages.dynalite-devices: 0.1.48 -> 0.47"
Date: Tue, 19 Dec 2023 19:02:53 +0000
Message-ID: <275472.c1863324117@nixpkgs.nixlore.dev>
In-Reply-To: <275472@nixpkgs.nixlore.dev>
References: <275472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275472#issuecomment-1863324117
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Version 0.47 is older than 0.1.48.

Please set `passthru.skipBulkUpdate`, or we'll run into this problem again and again.
