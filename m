From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] rocmPackages: extend ISA compatibility
Date: Sat, 23 Mar 2024 16:50:39 +0000
Message-ID: <298388.c2016545354@nixpkgs.nixlore.dev>
In-Reply-To: <298388@nixpkgs.nixlore.dev>
References: <298388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298388#issuecomment-2016545354
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think having that artificial barrier removed is a great change.

I just want to give you a heads up after quickly looking over that linked email:

It seems those patches are originally provided as git commits. Unless they need to be adapted somehow form the original commits, it would be better to integrate them by using `fetchpatch` instead of checking them in, like you can see for example in this change : https://github.com/NixOS/nixpkgs/commit/9a4f48bb251a2275293a85611a503b46bbdcf9cb
