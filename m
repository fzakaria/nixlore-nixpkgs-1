From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet/build-dotnet-module: fix eval of `fetch-deps`
Date: Fri, 13 Sep 2024 18:14:20 +0000
Message-ID: <341497.c2349754176@nixpkgs.nixlore.dev>
In-Reply-To: <341497@nixpkgs.nixlore.dev>
References: <341497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341497#issuecomment-2349754176
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I had the same thought initially, but it looked like it was doing something custom?

Nah, I just wanted it to have the package name in there.  Come to think of it, it probably should just use the package `name` (including version).  I can't think of a reason it would be useful to leave out the version.
