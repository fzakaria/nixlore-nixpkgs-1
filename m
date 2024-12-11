From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.elevenlabs: fix meta.changelog
Date: Wed, 11 Dec 2024 17:39:41 +0000
Message-ID: <362692.c2536664013@nixpkgs.nixlore.dev>
In-Reply-To: <362692@nixpkgs.nixlore.dev>
References: <362692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362692#issuecomment-2536664013
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I really don't understand the problem with using `src.rev` or `src.tag` but whatever.

> It seems quite related to the `pname` / `version` discussion that happens in many issues.

`repo = pname` is a very different situation since the two are only equal accidentally.
