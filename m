From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] check-meta: add a teams attribute
Date: Wed, 30 Apr 2025 00:10:11 +0000
Message-ID: <394797.c2840500558@nixpkgs.nixlore.dev>
In-Reply-To: <394797@nixpkgs.nixlore.dev>
References: <394797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394797#issuecomment-2840500558
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change breaks repology maintainer data. Also, there are now two attributes that can hold maintainer information. I don't see the improvement to be quite honest.

The whole change feels rushed and lacks work on the consumers even in our own ecosystem.

If it were up to me these changes would be reverted in full pending further work and sufficient discussion and review.
