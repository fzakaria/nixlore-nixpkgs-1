From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] squashfuse: Use fuse3 instead of fuse
Date: Tue, 29 Oct 2024 16:04:18 +0000
Message-ID: <340410.c2444716416@nixpkgs.nixlore.dev>
In-Reply-To: <340410@nixpkgs.nixlore.dev>
References: <340410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340410#issuecomment-2444716416
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> maybe try updating it, I didn't do any research but it looks pretty old

Indeed, but it does not have any dependent package as far as I can see, so we could technically ignore it

But I am highly in favor of updating it and then fixing the build failure.
