From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2024-04-22
Date: Fri, 03 May 2024 15:40:12 +0000
Message-ID: <306080.c2093265134@nixpkgs.nixlore.dev>
In-Reply-To: <306080@nixpkgs.nixlore.dev>
References: <306080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306080#issuecomment-2093265134
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, it's not great, bringing a few hundred build regressions (closest view probably [here](https://hydra.nixos.org/eval/1806057?compare=1806045#tabs-now-fail) so far), mostly because of python packages &ndash; but:
- I see nothing critical
- just waiting wouldn't help much, most likely
- ZHF will be soon, so hopefully the issues will attract more attention and get reduced.
