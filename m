From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2025-02-09
Date: Thu, 13 Feb 2025 00:39:04 +0000
Message-ID: <380680.c2655168734@nixpkgs.nixlore.dev>
In-Reply-To: <380680@nixpkgs.nixlore.dev>
References: <380680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380680#issuecomment-2655168734
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

haskellPackages.text-icu fails due to https://github.com/haskell/text-icu/issues/108 which probably causes quite a few regressions. The test seems probably safe to disable, I'll look into that.

Edit: see #382913.
