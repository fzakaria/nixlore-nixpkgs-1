From: "fidgetingbits" <fidgetingbits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zsh-zhooks: init at 0-unstable-10-31-2021
Date: Mon, 18 Mar 2024 01:44:09 +0000
Message-ID: <296562.c2002731218@nixpkgs.nixlore.dev>
In-Reply-To: <296562@nixpkgs.nixlore.dev>
References: <296562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296562#issuecomment-2002731218
X-GitHub-Login: fidgetingbits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! All of the suggestions have been fixed. 

One thing I remembered is that things should go into `pkgs/by-name/` now so I also moved it and renamed it zsh-zhooks to match the naming of most other zsh plugins. Let me know if there are any concerns with that.

I also just remembered there is a push to not use `with` anymore, so also tweaked that.
