From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] inochi-creator: 0.8.5 -> 0.8.6; inochi-session: 0.8.4 -> 0.8.7
Date: Mon, 30 Sep 2024 17:06:59 +0000
Message-ID: <343027.c2383734799@nixpkgs.nixlore.dev>
In-Reply-To: <343027@nixpkgs.nixlore.dev>
References: <343027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343027#issuecomment-2383734799
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think there is no `0.8.7` for inochi-creator, maybe it got deleted ?

The versioning is a bit funky here:
inochi-creator was ahead in version because 0.8.5 was a bugfix, so when inochi-creator 0.8.6 released inochi-session went from 0.8.4 to 0.8.6 to have their version synced. But then inochi-session had a bugfix, which became 0.8.7.
