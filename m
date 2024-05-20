From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] util-linux: 2.39.3 -> 2.40.1
Date: Mon, 20 May 2024 10:07:41 +0000
Message-ID: <309805.c2120122403@nixpkgs.nixlore.dev>
In-Reply-To: <309805@nixpkgs.nixlore.dev>
References: <309805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309805#issuecomment-2120122403
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's likely easily fixed by just disabling the PAM plugin on static builds.  But is there any point fixing that, even on staging, or will we revert this there as well?
