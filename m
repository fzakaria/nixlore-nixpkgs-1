From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feedback wanted: Enable git by default
Date: Sun, 14 Jul 2024 01:40:52 +0000
Message-ID: <325924.c2227161242@nixpkgs.nixlore.dev>
In-Reply-To: <325924@nixpkgs.nixlore.dev>
References: <325924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325924#issuecomment-2227161242
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It increases the default closure size about 300+MB

Please note that that's merely the closure size of git in isolation. It does not make any prediction about how much a typical system closure would grow if you added git as many of git's dependencies will be in the closure anyways.

You'd have to build a representative closure (i.e. minimal ISO) with and without git enabled and compare closure sizes.
