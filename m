From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] jetbrains: 2025.1.1 -> 2025.1.5
Date: Tue, 29 Jul 2025 16:04:54 +0000
Message-ID: <419026.r3068241273@nixpkgs.nixlore.dev>
In-Reply-To: <419026@nixpkgs.nixlore.dev>
References: <419026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419026#pullrequestreview-3068241273
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks ners! In general this good to merge for me now, however I'm not sure if we have a plan on how to proceed with the -src build errors on aarch64. https://github.com/NixOS/nixpkgs/pull/425814 is closed now, is there a follow-up PR for that? I'm guessing the -src builds are broken on unstable too and it's unrelated to this PR - does somebody know or should we re-check that before merging?

Reviewed-by: theCapypara <theCapypara@users.noreply.github.com>
