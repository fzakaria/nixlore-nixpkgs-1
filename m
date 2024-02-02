From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] galerio: init at 1.2.0
Date: Fri, 02 Feb 2024 00:02:33 +0000
Message-ID: <283030.c1922517319@nixpkgs.nixlore.dev>
In-Reply-To: <283030@nixpkgs.nixlore.dev>
References: <283030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283030#issuecomment-1922517319
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll have another look!

The easiest way for backporting is to add the backport label. A bot will automatically cherry-pick the commits and construct a new PR against the chosen branch, if it's able to (if there are conflicts, you'd have to do it manually)
