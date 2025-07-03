From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Fix build with gcc-15 for some core software
Date: Thu, 03 Jul 2025 08:37:28 +0000
Message-ID: <421115.c3031389792@nixpkgs.nixlore.dev>
In-Reply-To: <421115@nixpkgs.nixlore.dev>
References: <421115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421115#issuecomment-3031389792
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you elaborate why you decided to make it a zero-rebuild thing?

To explain where I'm coming from: on staging we explicitly schedule world-rebuilds anyways, so submitting the patches there doesn't make it worse and isn't extra effort I'd say. OTOH this makes the expressions slightly more complex (i.e. you'll need to clean this up -- at least when gcc<15 gets dropped) and you have slightly different sources (without a strong reason).
