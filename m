From: "antonmosich" <antonmosich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mealie: 2.7.1 -> 2.8.0; python3Packages.ingredient-parser-nlp: init at 2.0.0
Date: Tue, 01 Apr 2025 09:50:29 +0000
Message-ID: <392158.c2768809587@nixpkgs.nixlore.dev>
In-Reply-To: <392158@nixpkgs.nixlore.dev>
References: <392158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392158#issuecomment-2768809587
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, it seems I haven't done the update with enough attention to details, not only was the new ingredient parser added, but the old one removed as well. That makes the derivation a bit simpler, and and the `install_model.py` is no longer needed (and no longer exists in 2.8.0) either.
I added new commits on top, to make reviewing easier, but would squash them after approval.
Let's see whether `aarch64-linux` works now :) (Edit: it doesn't, it just times out without any logs)
