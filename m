From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] csharp-ls: add darwin platforms
Date: Mon, 15 Jan 2024 15:42:10 +0000
Message-ID: <281005.c1892404009@nixpkgs.nixlore.dev>
In-Reply-To: <281005@nixpkgs.nixlore.dev>
References: <281005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281005#issuecomment-1892404009
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based on conversations from matrix, `meta.platforms` is to be interpreted as "platforms supported upstream/all of the platforms the project hypothetically could be compiled for"

EDIT: I fail to locate the links because matrix search is being matrix search (i.e. being broken). I wanted to add, however, that in addition to `meta.platforms` one may have a finer control over evaluation and over how the attributes are interpreted by the CI using the `meta.hydraPlatforms` and `meta.badPlatforms`
