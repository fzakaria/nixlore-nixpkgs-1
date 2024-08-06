From: "cheriimoya" <cheriimoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] parmetis: use github/KarypisLab/ParMETIS as source
Date: Tue, 06 Aug 2024 10:00:33 +0000
Message-ID: <329102.c2270885771@nixpkgs.nixlore.dev>
In-Reply-To: <329102@nixpkgs.nixlore.dev>
References: <329102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329102#issuecomment-2270885771
X-GitHub-Login: cheriimoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested the latest commit and the simulation runs through, producing the correct results as expected. This is now using the metis package source as input, so maybe we could think about also switching the [metis source](https://github.com/KarypisLab/METIS/commit/c9032886f6073478d1013b4b2d75d59071530394#diff-ead07c84baac57a9542f388a07a2a5209456ce790b04251bc9bd7d179ea85cb1R2).
