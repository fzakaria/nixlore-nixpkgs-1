From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] modules/virtualisation: add shared options, merge various diskSize options
Date: Mon, 23 Sep 2024 13:50:42 +0000
Message-ID: <341058.r2322314845@nixpkgs.nixlore.dev>
In-Reply-To: <341058@nixpkgs.nixlore.dev>
References: <341058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341058#pullrequestreview-2322314845
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Let's merge this so it doesn't diverge.

The main design decision of this PR is to introduce a shared diskSize attribute between various disk outputs. This makes sense because each disk output requires a new evaluation (it wouldn't make sense to import multiple profiles with conflicting target settings in the same evaluation).

Reviewed-by: zimbatm <zimbatm@users.noreply.github.com>
