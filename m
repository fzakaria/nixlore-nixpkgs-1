From: "diegobfernandez" <diegobfernandez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] babashka: Add -H:PageSize=64K build option on aarch64
Date: Thu, 23 Nov 2023 23:28:49 +0000
Message-ID: <268774.c1824992308@nixpkgs.nixlore.dev>
In-Reply-To: <268774@nixpkgs.nixlore.dev>
References: <268774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268774#issuecomment-1824992308
X-GitHub-Login: diegobfernandez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got it. I will close this one and reference it in a new PR with the changes in `buildGraalvmNativeImage`. The changes are ready I just didn't had the chance to test all packages that rely on it (so far I tested babashka, clojure-lsp and cljfmt).
