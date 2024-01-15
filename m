From: "emilioziniades" <emilioziniades@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] csharp-ls: add darwin platforms
Date: Mon, 15 Jan 2024 18:03:05 +0000
Message-ID: <281005.c1892595910@nixpkgs.nixlore.dev>
In-Reply-To: <281005@nixpkgs.nixlore.dev>
References: <281005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281005#issuecomment-1892595910
X-GitHub-Login: emilioziniades
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Based on conversations from matrix, `meta.platforms` is to be interpreted as "platforms supported upstream/all of the platforms the project hypothetically could be compiled for"

In this case I tend to agree with @GaetanLepage that it should be `platforms.unix` since it _could_ be built on any unix hosts (and also windows for that matter). I've updated the commit to reflect that.
