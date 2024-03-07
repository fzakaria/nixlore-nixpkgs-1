From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua: fix longstanding bug in lua envHook causing relative module imports to stop working
Date: Thu, 07 Mar 2024 13:52:11 +0000
Message-ID: <289135.c1983551832@nixpkgs.nixlore.dev>
In-Reply-To: <289135@nixpkgs.nixlore.dev>
References: <289135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289135#issuecomment-1983551832
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto: perhaps we should revert this PR for now, so that there's not so much time pressure on this?  The staging-next PR is basically waiting for this now, delaying other changes including security fixes.
