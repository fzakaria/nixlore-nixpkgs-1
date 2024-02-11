From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] c-blosc2: init at 2.13.2, python3Packages.blosc2: 2.3.2 -> 2.5.1
Date: Sun, 11 Feb 2024 08:53:24 +0000
Message-ID: <287081.c1937479255@nixpkgs.nixlore.dev>
In-Reply-To: <287081@nixpkgs.nixlore.dev>
References: <287081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287081#issuecomment-1937479255
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sometimes adding a hack to CI is ok, but exempting packages with a number at the end is overly broad to me. So I think this is the right solution, for now. We can always reconsider later if we get tens or hundreds of packages like this.
