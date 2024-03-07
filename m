From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.*: normalize pname
Date: Thu, 07 Mar 2024 23:23:30 +0000
Message-ID: <294144.c1984770920@nixpkgs.nixlore.dev>
In-Reply-To: <294144@nixpkgs.nixlore.dev>
References: <294144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294144#issuecomment-1984770920
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @dotlambda should we split this up?

Yes. I feel uncomfortable changing many packages in one commit unless it causes zero rebuilds.
