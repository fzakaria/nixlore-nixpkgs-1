From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: picom
Date: Wed, 13 Nov 2024 12:09:58 +0000
Message-ID: <355643.c2473432955@nixpkgs.nixlore.dev>
In-Reply-To: <355643@nixpkgs.nixlore.dev>
References: <355643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355643#issuecomment-2473432955
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also the reason for this failure is the picom maintainer modifying the 12.4 git tag:

> (Sorry, I shouldn't have moved the v12.4, this will not happen again. This release cycle is short to minimize the impact.)

- https://github.com/yshui/picom/releases/tag/v12.5


> (Note: the v12.4 git tag has been moved at 2024-Nov-12 09:42 UTC to fix wrong version number displayed in picom --version)

- https://github.com/yshui/picom/releases/tag/v12.4
