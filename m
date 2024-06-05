From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] xtensor & xsimd updates
Date: Wed, 05 Jun 2024 07:47:51 +0000
Message-ID: <313306.c2149113997@nixpkgs.nixlore.dev>
In-Reply-To: <313306@nixpkgs.nixlore.dev>
References: <313306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313306#issuecomment-2149113997
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aish it's weird, this build passed when it was applied on branch `master`, here is the proof:

https://github.com/NixOS/nixpkgs/pull/312745/checks?check_run_id=25145368265

I opened an new upstream issue regarding this: https://github.com/xtensor-stack/xsimd/issues/1030 .

Let's see if they will reply quick. If not, I have a Nixpkgs commit that disables the failing test for Darwin, that I will add to the staging-next PR (https://github.com/NixOS/nixpkgs/pull/316075).
