From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/labeler-no-sync: fix backport labelling
Date: Sat, 01 Feb 2025 16:12:58 +0000
Message-ID: <378567.c2629011458@nixpkgs.nixlore.dev>
In-Reply-To: <378567@nixpkgs.nixlore.dev>
References: <378567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378567#issuecomment-2629011458
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The codeowners check job must fail here, because it's still looking in `ci/OWNERS` as defined on master.
