From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lixPackageSets.latest.nil: init
Date: Tue, 08 Jul 2025 19:32:44 +0000
Message-ID: <407870.r2998888062@nixpkgs.nixlore.dev>
In-Reply-To: <407870@nixpkgs.nixlore.dev>
References: <407870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407870#pullrequestreview-2998888062
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Ah, yeah. This is only used for tests IIRC and maybe we could factor those out into a separate derivation? But it does ensure it hits cache, which, thank goodness.

No objection to releasing this.

Reviewed-by: lf- <lf-@users.noreply.github.com>
