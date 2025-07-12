From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.getExe, writeTextFile, makeScriptWriter: allow `lib.getExe` to return the store path of bare scripts
Date: Sat, 12 Jul 2025 11:38:52 +0000
Message-ID: <424558.c3065110161@nixpkgs.nixlore.dev>
In-Reply-To: <424558@nixpkgs.nixlore.dev>
References: <424558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424558#issuecomment-3065110161
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you referring to the fact that `getExe` will fall back to the `pname` and produce an incorrect path? We already produce a warning for that case and I think we're about due to make it an error instead.
