From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] azure-cli: move to by-name, nixfmt
Date: Wed, 10 Jul 2024 09:25:51 +0000
Message-ID: <325950.c2220002165@nixpkgs.nixlore.dev>
In-Reply-To: <325950@nixpkgs.nixlore.dev>
References: <325950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325950#issuecomment-2220002165
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The repo will be formatted *anyway*. Which can cause breakages, for example, update scripts (#310700).
We are better knowing how things are actually going to be.

I will add the commit to `.git-blame-ignore-revs` then.
