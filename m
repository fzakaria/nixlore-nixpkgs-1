From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] squid: 5.9 -> 6.6
Date: Tue, 12 Dec 2023 15:13:30 +0000
Message-ID: <273464.c1852236008@nixpkgs.nixlore.dev>
In-Reply-To: <273464@nixpkgs.nixlore.dev>
References: <273464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273464#issuecomment-1852236008
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, it looks like this server-trigger issue crashes 6.6 worker (I get a full Squid restart in the log, on the bright side Squid succeeds at self-auto-restart without service supervisor help or anything). 

https://github.com/MegaManSec/Squid-Security-Audit/blob/main/chunked-stackoverflow.md

It's annoying but not hard to opt-in to ignore vulnerabilities of a package, so maybe let's keep it for now? (Not 100% sure)
