From: "FirelightFlagboy" <FirelightFlagboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plover.dev: 4.0.0.dev10 -> 4.0.0
Date: Tue, 29 Apr 2025 08:24:12 +0000
Message-ID: <303669.c2837915140@nixpkgs.nixlore.dev>
In-Reply-To: <303669@nixpkgs.nixlore.dev>
References: <303669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303669#issuecomment-2837915140
X-GitHub-Login: FirelightFlagboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zedseven, I've added the missing fix for `1. The GUI wasn't working ...` and tested that the GUI started.

How where you able to determine the error ? 
I've tried to search in the build log or the debug log of the running application but I did not see error related `UnknownExtra` (by search for the word / part of it)

(I've already included the fix for `2. [...] it couldn't find libdbus-1 ...` previously)
