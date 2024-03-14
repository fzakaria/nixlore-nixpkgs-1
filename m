From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.msldap: 0.5.9 -> 0.5.10
Date: Thu, 14 Mar 2024 01:30:21 +0000
Message-ID: <295743.r1935485862@nixpkgs.nixlore.dev>
In-Reply-To: <295743@nixpkgs.nixlore.dev>
References: <295743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295743#pullrequestreview-1935485862
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

`propagatedBuildInputs` should agree with what's in https://github.com/skelsec/msldap/blob/0.5.10/setup.py#L49-L59
