From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2024-06-24
Date: Wed, 03 Jul 2024 06:46:45 +0000
Message-ID: <322145.c2205215849@nixpkgs.nixlore.dev>
In-Reply-To: <322145@nixpkgs.nixlore.dev>
References: <322145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322145#issuecomment-2205215849
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [ ] `nodejs` on *-darwin still unresolved
  to be fixed by #262124
- [x] `_7zz.src`: something in `master..staging-next` changed the FOD result, probably as interaction with the custom postFetch
  https://github.com/NixOS/nixpkgs/pull/324339
