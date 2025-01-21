From: "uncenter" <uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruff: 0.9.1 -> 0.9.2
Date: Tue, 21 Jan 2025 01:57:46 +0000
Message-ID: <374335.c2603471987@nixpkgs.nixlore.dev>
In-Reply-To: <374335@nixpkgs.nixlore.dev>
References: <374335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374335#issuecomment-2603471987
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why was this merged so quickly? @GaetanLepage your own nixpkgs-review result shows `ruff` failing on all darwin architectures. At the bare minimum `ruff` should have been marked as broken initially, or at best the changes from #374697 should have been done here *before* merging.
