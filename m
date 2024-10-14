From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.imageio: 2.35.1 -> 2.36.0
Date: Mon, 14 Oct 2024 12:29:01 +0000
Message-ID: <348456.c2411093173@nixpkgs.nixlore.dev>
In-Reply-To: <348456@nixpkgs.nixlore.dev>
References: <348456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348456#issuecomment-2411093173
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You have an idea if the python 3.11 regressions are caused by this PR or what else? 😅

The culprit is `python311Packages.pyqt6` and it also fails on `master` (probably since the merge of `staging-next`).
Also, there is `wandb` which is failing also on `master`.
