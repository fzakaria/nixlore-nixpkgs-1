From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix channel blockers for Rust 1.80
Date: Tue, 06 Aug 2024 08:33:13 +0000
Message-ID: <332176.c2270697524@nixpkgs.nixlore.dev>
In-Reply-To: <332176@nixpkgs.nixlore.dev>
References: <332176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332176#issuecomment-2270697524
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not 100% sure this is fixed on Nsncd's side. See https://github.com/twosigma/nsncd/issues/117#issuecomment-2267504568 and https://github.com/srd424/nsncd/actions/runs/10235189099/job/28315666470#step:6:83 .

That's a lot to rebuild, I'll wait for hydra to rebuild everything. I'll fix that upstream if the issue is still here.
