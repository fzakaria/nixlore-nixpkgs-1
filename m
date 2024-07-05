From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.doRename: add test for nested option priorities
Date: Fri, 05 Jul 2024 23:01:08 +0000
Message-ID: <324798.c2211489978@nixpkgs.nixlore.dev>
In-Reply-To: <324798@nixpkgs.nixlore.dev>
References: <324798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324798#issuecomment-2211489978
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`doRename` requires paths to actual options; not trees of them. I don't think its implementation or interface are suitable this, so I've opened
- https://github.com/NixOS/nixpkgs/pull/324917
