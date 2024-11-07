From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.hidapi: 0.14.0 -> 0.14.0.post2
Date: Thu, 07 Nov 2024 20:13:46 +0000
Message-ID: <329704.c2463126142@nixpkgs.nixlore.dev>
In-Reply-To: <329704@nixpkgs.nixlore.dev>
References: <329704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329704#issuecomment-2463126142
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think this means that `libusb` and `udev` can be removed from the NixOS package, right?  Shall I create a PR or will you take care of it?

udev is still required imho

you can try to do the PR and I will test it
