From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/check-meta: fix hint allowNonSourcePredicate for python packages
Date: Tue, 26 Dec 2023 22:37:01 +0000
Message-ID: <273449.c1869804394@nixpkgs.nixlore.dev>
In-Reply-To: <273449@nixpkgs.nixlore.dev>
References: <273449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273449#issuecomment-1869804394
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Feels it would be nicer to keep it suggesting `lib.getName` because it seems people would usually want to allow-list

Yes but then we would need to change the other end of the code which would break peoples configs and I wanted to avoid that if possible.
