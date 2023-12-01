From: "mfrischknecht" <mfrischknecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gawkextlib.haru: fix compilation errors due to typos fixed in libharu
Date: Fri, 01 Dec 2023 19:20:09 +0000
Message-ID: <271510.c1836647333@nixpkgs.nixlore.dev>
In-Reply-To: <271510@nixpkgs.nixlore.dev>
References: <271510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271510#issuecomment-1836647333
X-GitHub-Login: mfrischknecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tomberek 

I thought it's likely better for the readability of the file if we can specify patches selectively for extensions that need them (instead of having to list them globally), which is why I added a `patches` argument to the `buildExtension` function: https://github.com/NixOS/nixpkgs/pull/271510/commits/bce0bd56e80922990dd2e322476db6c73f6547a0

I hope that's alright. If you know of a better way to achieve this, I'm interested to learn :)
