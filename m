From: "kesor" <kesor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] opencode: 0.0.52 -> 0.1.194
Date: Tue, 01 Jul 2025 12:46:15 +0000
Message-ID: <419604.c3023870613@nixpkgs.nixlore.dev>
In-Reply-To: <419604@nixpkgs.nixlore.dev>
References: <419604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419604#issuecomment-3023870613
X-GitHub-Login: kesor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another "strangeness" with this derivation. I changed the version variable to `0.1.171` without changing anything else. It built and reports 0.1.171 with `opencode --version`, but it didn't say that any of the hashes were incorrect. idk if its just the diff of 169 vs 171 that has the same hashes, or if its the derivation that masks the version and forces the version into the binary via `-Xmain.Version` and `--define OPENCODE_VERSION`.
