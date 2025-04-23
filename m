From: "renesat" <renesat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.qpsolvers: 4.5.1 -> 4.6.0
Date: Wed, 23 Apr 2025 11:10:00 +0000
Message-ID: <400809.c2823932422@nixpkgs.nixlore.dev>
In-Reply-To: <400809@nixpkgs.nixlore.dev>
References: <400809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400809#issuecomment-2823932422
X-GitHub-Login: renesat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> New optional dependency kvxopt

Yes, I see.

I think we need to merge this (all working fine). After I will create PR for new optimiser and some test dependency (forgot to add some optimiser to `nativeCheckInputs`)
