From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: yabridge build fails with unknown compiler error
Date: Tue, 08 Apr 2025 19:03:45 +0000
Message-ID: <395533.c2787414034@nixpkgs.nixlore.dev>
In-Reply-To: <395533@nixpkgs.nixlore.dev>
References: <395533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395533#issuecomment-2787414034
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should be fixed since #396610, but I've also opened a new PR to pin a version of wine specifically for yabridge (to avoid future problems): #396982.
