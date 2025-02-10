From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mas: 1.8.6 -> 1.9.0
Date: Mon, 10 Feb 2025 00:06:01 +0000
Message-ID: <379858.r2604501668@nixpkgs.nixlore.dev>
In-Reply-To: <379858@nixpkgs.nixlore.dev>
References: <379858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379858#pullrequestreview-2604501668
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please drop the formatting commit; the file was already formatted according to `nixfmt-rfc-style` rules, whereas it looks like you have formatted it with `nixfmt-classic`. Yes, confusing, I know; [the error](https://github.com/NixOS/nixpkgs/actions/runs/13183175083/job/36798853654?pr=379858) tells you how to get the right formatter.

Other than that and the comment I’ve left, this looks good to me. No need to handle trivial stuff like `finalAttrs`/`meta.platforms` in an unrelated PR.
