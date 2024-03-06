From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Plasma 6.0.1
Date: Wed, 06 Mar 2024 08:20:58 +0000
Message-ID: <293690.c1980315096@nixpkgs.nixlore.dev>
In-Reply-To: <293690@nixpkgs.nixlore.dev>
References: <293690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293690#issuecomment-1980315096
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The scripts pick up everything that's still released as part of the big package sets, even stuff that's not ported yet. We can probably filter it out if we really wanted to, but I've just been manually setting `meta.broken` where appropriate.
