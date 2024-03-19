From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.attrsets: Correct wrong documentation in `getLib` etc
Date: Tue, 19 Mar 2024 02:21:53 +0000
Message-ID: <286518.c2005621951@nixpkgs.nixlore.dev>
In-Reply-To: <286518@nixpkgs.nixlore.dev>
References: <286518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286518#issuecomment-2005621951
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not convinced this is actually a documentation issue.

i'm curious if everything is would still build correctly if `lib.attrsets.getOutput` returned `pkg.outPath` instead of just `pkg`, as it seems like that was the original intent, and it went unnoticed due to string interpolation coercing via outPath anyways.
