From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.robomachine: normalize pname
Date: Fri, 15 Mar 2024 09:54:55 +0000
Message-ID: <294823.c1999307403@nixpkgs.nixlore.dev>
In-Reply-To: <294823@nixpkgs.nixlore.dev>
References: <294823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294823#issuecomment-1999307403
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, it isn't? That is broken because pyparsing has the wrong version and argparse is missing and as you can see in the error message the wheel is correctly picked up.
