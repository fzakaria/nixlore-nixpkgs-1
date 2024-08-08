From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.llm: 0.14 -> 0.15, python311Packages.sqlite-utils: 3.36 -> 3.37
Date: Thu, 08 Aug 2024 16:08:39 +0000
Message-ID: <333251.r2228318764@nixpkgs.nixlore.dev>
In-Reply-To: <333251@nixpkgs.nixlore.dev>
References: <333251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333251#pullrequestreview-2228318764
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please replace `nativeBuildInputs` with `build-system` and `propagatedBuildInputs` with `dependencies`.
