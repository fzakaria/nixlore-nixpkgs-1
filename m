From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dvdauthor: fix cross build
Date: Fri, 20 Jun 2025 21:28:33 +0000
Message-ID: <373460.c2992979194@nixpkgs.nixlore.dev>
In-Reply-To: <373460@nixpkgs.nixlore.dev>
References: <373460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373460#issuecomment-2992979194
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@b0lle created https://github.com/NixOS/nixpkgs/issues/418548 : subscribe to that if you want to be notified of updates or when a fix lands.

reverting this patch does not fix the dvdauthor build for me. my guess is either a change in autoreconfHook or libxml2, but poking there i don't find anything immediately.
