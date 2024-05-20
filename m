From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clonehero segfaults on launch
Date: Mon, 20 May 2024 14:52:10 +0000
Message-ID: <313012.c2120622520@nixpkgs.nixlore.dev>
In-Reply-To: <313012@nixpkgs.nixlore.dev>
References: <313012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313012#issuecomment-2120622520
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh yep, sorry! Looks like it's the same issue, but for the nixos-23.11 release branch and we just never backported the fix. This should fix it: https://github.com/NixOS/nixpkgs/pull/313149.
