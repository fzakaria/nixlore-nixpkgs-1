From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] osu-lazer{,-bin}: 2024.817.0 -> 2024.906.1
Date: Sat, 07 Sep 2024 19:27:24 +0000
Message-ID: <340125.c2336413534@nixpkgs.nixlore.dev>
In-Reply-To: <340125@nixpkgs.nixlore.dev>
References: <340125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340125#issuecomment-2336413534
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we need to set the environment variable for Darwin systems as well?

I think you can ignore Darwin for now, but if you want to try maybe we can wrap the binary like we do in Linux?
