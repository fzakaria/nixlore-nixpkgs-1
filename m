From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.instructor: 1.5.0 -> 1.6.3
Date: Fri, 01 Nov 2024 23:56:48 +0000
Message-ID: <351795.c2452733201@nixpkgs.nixlore.dev>
In-Reply-To: <351795@nixpkgs.nixlore.dev>
References: <351795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351795#issuecomment-2452733201
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think it'd be worth having both pydantic 1 and 2 in nixpkgs. Many packages did not migrate to pydantic 2.

They are both in nixpkgs. You can use `packageOverrides` inside dbx to set `pydantic = self.pydantic_1`.
