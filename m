From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] swt: 4.5 -> 4.33 & more
Date: Mon, 07 Oct 2024 08:26:06 +0000
Message-ID: <347022.c2396252269@nixpkgs.nixlore.dev>
In-Reply-To: <347022@nixpkgs.nixlore.dev>
References: <347022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347022#issuecomment-2396252269
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

swt (and glib and gtk3) was added to dbeaver-bin because of https://github.com/NixOS/nixpkgs/issues/330889.
TLDR: without those changes it works for some people but not for others.
I'll test if it works with this PR using docker where the issue can be easily reproduced.
