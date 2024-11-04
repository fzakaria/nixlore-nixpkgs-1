From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: use makeBinaryWrapper to wrap kitty executable
Date: Mon, 04 Nov 2024 03:02:17 +0000
Message-ID: <352795.c2453745627@nixpkgs.nixlore.dev>
In-Reply-To: <352795@nixpkgs.nixlore.dev>
References: <352795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352795#issuecomment-2453745627
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like this is because the x86_64 version is unsigned and unnotarized.

https://forums.mozillazine.org/viewtopic.php?p=14987067#p14987067
