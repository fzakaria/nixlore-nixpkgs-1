From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchYarnBerryDeps: init
Date: Tue, 22 Apr 2025 06:07:23 +0000
Message-ID: <399404.r2782857814@nixpkgs.nixlore.dev>
In-Reply-To: <399404@nixpkgs.nixlore.dev>
References: <399404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399404#pullrequestreview-2782857814
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just deleting the pgadmin update script (which does not only update the yarn hash) isn't ok. Either ask me how we can migrate it, or try to remove the yarn specific parts. But blandly deleting it is IMHO not ok!
Also I would wish for more details about your deep changes into the yarn ecosystem (preferably also as docs) and an entry into release docs.
