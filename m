From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.getExe, writeTextFile, makeScriptWriter: allow `lib.getExe` to return the store path of bare scripts
Date: Sat, 12 Jul 2025 10:49:43 +0000
Message-ID: <424558.c3065058902@nixpkgs.nixlore.dev>
In-Reply-To: <424558@nixpkgs.nixlore.dev>
References: <424558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424558#issuecomment-3065058902
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Feel like it would be better to use the variants of these that write into a `bin` directory instead? They won't work when added to `environment.systemPackages`, for instance, which is confusing.
