From: "Triton171" <Triton171@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nextcloud: add backup & restore scripts
Date: Sun, 30 Jun 2024 17:16:31 +0000
Message-ID: <278704.c2198625846@nixpkgs.nixlore.dev>
In-Reply-To: <278704@nixpkgs.nixlore.dev>
References: <278704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278704#issuecomment-2198625846
X-GitHub-Login: Triton171
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for taking so long to respond, I was a bit busy. I rebased onto the latest `master`, which mainly required fixing the tests (the only thing I changed in the actual scripts is adding the `--if-exists` flag to `pg_restore`). The PR should be done now, so the only thing missing is a maintainer willing to review it. I'm new to contributing to NixOS so please let me know if there's anything else I should do to hopefully get this merged.
