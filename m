From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildFlutterApplication: add macos support
Date: Thu, 16 May 2024 02:23:24 +0000
Message-ID: <311848.c2113888281@nixpkgs.nixlore.dev>
In-Reply-To: <311848@nixpkgs.nixlore.dev>
References: <311848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311848#issuecomment-2113888281
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This was my approach for providing plutil

Looks good, I'll add that in but keep `xcbuild` in the build support as well so it can call anything needed in there as well.
