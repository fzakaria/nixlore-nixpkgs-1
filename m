From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nodejs: fix sandboxed build on darwin
Date: Fri, 07 Jun 2024 20:26:59 +0000
Message-ID: <262124.c2155500033@nixpkgs.nixlore.dev>
In-Reply-To: <262124@nixpkgs.nixlore.dev>
References: <262124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262124#issuecomment-2155500033
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tie I vaguely remember trying to wrap my head around all the fd limits on MacOS (and how they seem independently configurable but not all of them seem to take effect). Perhaps `launchctl limit maxfiles` will elucidate the issue? https://superuser.com/questions/1369590/launchctl-limit-maxfiles-vs-sysctl-kern-maxfilesperproc
