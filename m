From: "jmoggr" <jmoggr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pnpm.fetchDeps: non-deterministic hash
Date: Mon, 07 Jul 2025 12:46:48 +0000
Message-ID: <422889.c3044923922@nixpkgs.nixlore.dev>
In-Reply-To: <422889@nixpkgs.nixlore.dev>
References: <422889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422889#issuecomment-3044923922
X-GitHub-Login: jmoggr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested the PR and it worked! It fixed a build error in Github actions CI caused by a hash mismatch.

Thank you!

before: [ci logs](https://github.com/ToposInstitute/CatColab/actions/runs/16116868134/job/45472681905),  [commit](https://github.com/ToposInstitute/CatColab/pull/560/commits/4707fb5ad126f542e6d291aa43ba366ce7885772)
after: [ci logs](https://github.com/ToposInstitute/CatColab/actions/runs/16117029903/job/45473195418), [commit](https://github.com/ToposInstitute/CatColab/pull/560/commits/4cd9d432060c90b2975ee331bf419c891cf21a4a)
