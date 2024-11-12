From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vtsls: init at 0.2.6
Date: Tue, 12 Nov 2024 06:07:41 +0000
Message-ID: <347284.c2469684087@nixpkgs.nixlore.dev>
In-Reply-To: <347284@nixpkgs.nixlore.dev>
References: <347284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347284#issuecomment-2469684087
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @redtech fixed, thanks!
> 
> I'm not that familiar with nix, yet; Should I always avoid `with` expressions? Is it expensive to evaluate or something else?

We try to avoid using it in front of attribute sets indeed. I don't have all the reasons at the moment (I'm on the smartphone) but they can be found in the issue queue pretty easily.
