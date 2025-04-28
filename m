From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mold: 2.38.0 -> 2.39.0
Date: Mon, 28 Apr 2025 21:26:11 +0000
Message-ID: <402472.r2800916216@nixpkgs.nixlore.dev>
In-Reply-To: <402472@nixpkgs.nixlore.dev>
References: <402472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402472#pullrequestreview-2800916216
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The reason it failed the vet was because you changed the attribute name in the package definition.
https://github.com/NixOS/nixpkgs/pull/402472/commits/8c67f48c1b3db5211c080182752840d92f61f24a#diff-f8b4de2887568c28f0b6e63f3e20e2dce9e6b4bf46a61fe414a6b7e618f944d5R10

 Just change the override in all-packages as it was before. I tested it locally and it works fine.
