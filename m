From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet/build-dotnet-module: fix eval of `fetch-deps`
Date: Fri, 13 Sep 2024 14:41:09 +0000
Message-ID: <341497.c2349123483@nixpkgs.nixlore.dev>
In-Reply-To: <341497@nixpkgs.nixlore.dev>
References: <341497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341497#issuecomment-2349123483
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder if this should be using `lib.getName`?  I'm just not sure if it would be better to do `lib.getName finalAttrs.name` or `lib.getName finalAttrs.finalPackage`. :thinking: 

I had the same thought initially, but it looked like it was doing something custom?
