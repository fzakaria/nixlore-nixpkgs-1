From: "michaeladler" <michaeladler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaprompt: install man page
Date: Fri, 08 Nov 2024 09:00:32 +0000
Message-ID: <354424.c2464170968@nixpkgs.nixlore.dev>
In-Reply-To: <354424@nixpkgs.nixlore.dev>
References: <354424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354424#issuecomment-2464170968
X-GitHub-Login: michaeladler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops. Thanks again and sorry I missed that. The generated package works fine but I noticed it's missing the man page, so I changed this MR by dropping the new package and adding the man page to the overrides instead.
