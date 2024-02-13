From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.qcodes: fix src, wheel version
Date: Tue, 13 Feb 2024 13:10:20 +0000
Message-ID: <288404.c1941483316@nixpkgs.nixlore.dev>
In-Reply-To: <288404@nixpkgs.nixlore.dev>
References: <288404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288404#issuecomment-1941483316
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know how to disable tests; you don't have to quote the manual at me. My point was, if you saw the linked issues, I have no way of knowing which tests are relevant, as (outside of the error) I see no common thread between them.

IMO It's a waste of time to try disabling them one-by-one - either we disable tests entirely or we find a different approach. If you have an idea for the latter I'm open to it, else I might just go with the former.

@evilmav Do you have any suggestions for this?
