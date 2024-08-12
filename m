From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stats: build from source
Date: Mon, 12 Aug 2024 08:13:56 +0000
Message-ID: <333546.c2283353390@nixpkgs.nixlore.dev>
In-Reply-To: <333546@nixpkgs.nixlore.dev>
References: <333546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333546#issuecomment-2283353390
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DontEatOreo not sure what the problem is here, but plenty of Darwin apps I tried to compile from source failed because of `xcbuild`, which doesn't exactly work like Xcode's (https://github.com/facebookarchive/xcbuild, it's an archived project, last updated 5YA).

Could you please push your latest changes here so I can have a look? 

It would also be great to mark this PR as a draft for the time being.
