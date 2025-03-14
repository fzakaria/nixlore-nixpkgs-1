From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "linux: simplify toolchain selection"
Date: Fri, 14 Mar 2025 14:03:05 +0000
Message-ID: <389485.c2724800674@nixpkgs.nixlore.dev>
In-Reply-To: <389485@nixpkgs.nixlore.dev>
References: <389485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389485#issuecomment-2724800674
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just build the kernels themselves, modules shouldn't break with this kind of thing.
