From: "opl-" <opl-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SDDM Greeter crashes in some combination used with kwin
Date: Fri, 16 Aug 2024 02:32:10 +0000
Message-ID: <311450.c2292622003@nixpkgs.nixlore.dev>
In-Reply-To: <311450@nixpkgs.nixlore.dev>
References: <311450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311450#issuecomment-2292622003
X-GitHub-Login: opl-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I created the newer #323396 issue, it was to track SDDM completely crashing, showing the user the journal logs. My understanding at the time was that the symptoms for this issue (#311450) are that the SDDM Greeter starts, but leaves the user on a black screen with nothing but a cursor. I only just noticed the cursor has never been mentioned in this issue.

Still, since both problems manifested differently and were fixed with different config changes for me, it seems to me like these are two different problems with different root causes.
