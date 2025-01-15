From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rsync: 3.3.0 -> 3.4.1
Date: Wed, 15 Jan 2025 16:41:07 +0000
Message-ID: <373845.c2593416357@nixpkgs.nixlore.dev>
In-Reply-To: <373845@nixpkgs.nixlore.dev>
References: <373845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373845#issuecomment-2593416357
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I changed the target and added a fix for a regression (https://github.com/RsyncProject/rsync/issues/702) introduced by one of the security fixes.

We also might want the fix for https://github.com/RsyncProject/rsync/issues/704 before moving forward with this.
