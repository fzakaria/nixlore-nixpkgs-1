From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.markitdown: init at 0-unstable-2024-12-18
Date: Tue, 17 Dec 2024 17:47:28 +0000
Message-ID: <365681.c2549168974@nixpkgs.nixlore.dev>
In-Reply-To: <365681@nixpkgs.nixlore.dev>
References: <365681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365681#issuecomment-2549168974
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd suggest passing the additional test paths via pytest args
> 
> https://github.com/NixOS/nixpkgs/blob/a33ea1ad5c6cb97a3208be54ab68599c4f36e79d/pkgs/development/interpreters/python/hooks/pytest-check-hook.sh#L52

Thank you, this is what I did. I couldn't enable tests everywhere because they are relying on `nose` which is no more supported.
