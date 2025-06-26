From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mistral-rs: 0.5.0 -> 0.7.0
Date: Thu, 26 Jun 2025 23:08:45 +0000
Message-ID: <415771.c3010508736@nixpkgs.nixlore.dev>
In-Reply-To: <415771@nixpkgs.nixlore.dev>
References: <415771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415771#issuecomment-3010508736
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @GaetanLepage I can update to 0.6.1 if that would make this easier wrt patches!

Unfortunately, I still get the same error.
I did backport the patch from https://github.com/EricLBuehler/mistral.rs/pull/1518, and set `MISTRALRS_METAL_PRECOMPILE` to `false`. Nevertheless, it seems that it still tries to pre-compile shaders:
https://github.com/GaetanLepage/nixpkgs-review-gha/actions/runs/15913644620/job/44886745269
