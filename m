From: "litchipi" <litchipi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mealie: install frontend dependencies with `--ignore-engines` until upstream supports Node.js 20+
Date: Tue, 06 May 2025 09:07:56 +0000
Message-ID: <403959.c2853811211@nixpkgs.nixlore.dev>
In-Reply-To: <403959@nixpkgs.nixlore.dev>
References: <403959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403959#issuecomment-2853811211
X-GitHub-Login: litchipi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Node20 only has one breaking change with node20, which is the `url.parse` function (source https://www.itmagination.com/blog/introducing-node-js-20-new-features-updates-and-improvements), and I could not find this code anywhere in the codebase of mealie.

So that should not break anything, and should be safe as a temporary hack before the migration to Nuxt3 is completed on their side.
