From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perl: add comment why enableParallelBuilding is disabled
Date: Thu, 29 Feb 2024 17:23:33 +0000
Message-ID: <292344.c1971611740@nixpkgs.nixlore.dev>
In-Reply-To: <292344@nixpkgs.nixlore.dev>
References: <292344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292344#issuecomment-1971611740
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't think we need to wait more than one staging cycle for this to reach master.

I'm testing `enableParallelBuilding = !crossCompiling`, and will do a PR for it shortly.
