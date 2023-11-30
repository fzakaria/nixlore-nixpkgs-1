From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon; Releasenotes and (possibly) better error messages for `streamingProcesses`
Date: Thu, 30 Nov 2023 20:41:26 +0000
Message-ID: <270522.c1834530819@nixpkgs.nixlore.dev>
In-Reply-To: <270522@nixpkgs.nixlore.dev>
References: <270522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270522#issuecomment-1834530819
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No big deal, recovering is important as well.
Despite the release already having been made, AFAIK backports can still be made to the release notes. In this particular case we are not invalidating any of the information in there, but just clarify some update instructions for those who have not upgraded and not read the release notes so far.

I've dropped the idea with the assertions and have rebased the release notes changes onto latest master.
This of course then needs a backport.
