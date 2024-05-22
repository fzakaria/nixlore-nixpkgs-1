From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pypdf: 4.1.0 -> 4.2.0
Date: Wed, 22 May 2024 22:08:44 +0000
Message-ID: <313482.c2125859586@nixpkgs.nixlore.dev>
In-Reply-To: <313482@nixpkgs.nixlore.dev>
References: <313482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313482#issuecomment-2125859586
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My run of nixkpgs-review had a slightly different result, `pretix` built successfully:

Since `nixpkgs-review` builds on a merge of the PR and target branch, it might be an issue resolved in `master` between our builds.

> `xhtml2pdf` was already broken on `master`: https://hydra.nixos.org/build/260201967 `comic-mandown` as well: https://hydra.nixos.org/build/260729304

:+1:
