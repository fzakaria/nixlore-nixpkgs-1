From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audiveris: init at 5.3.1
Date: Thu, 26 Dec 2024 17:02:51 +0000
Message-ID: <282848.c2562955214@nixpkgs.nixlore.dev>
In-Reply-To: <282848@nixpkgs.nixlore.dev>
References: <282848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282848#issuecomment-2562955214
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> #272380 got merged, so you should adapt this (it should greatly simplify the code). See https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/gradle.section.md

@chayleaf Full ACK. When I wrote the PR, I think `mitmCache` wasn't widely used, so I took the approach I saw in other packages. Updated the PR accordingly.

(CC @FliegendeWurst)
