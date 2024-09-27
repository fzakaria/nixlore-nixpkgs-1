From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildDubPackage: split into hooks and into importDubLock
Date: Fri, 27 Sep 2024 20:08:39 +0000
Message-ID: <344744.c2379977499@nixpkgs.nixlore.dev>
In-Reply-To: <344744@nixpkgs.nixlore.dev>
References: <344744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344744#issuecomment-2379977499
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I reverted the part that moved from the original directories. We don't really have to do that in this PR.
