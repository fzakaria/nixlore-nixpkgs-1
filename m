From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xpra attach fails with "NameError: name 'xsync' is not defined"
Date: Tue, 08 Oct 2024 15:22:55 +0000
Message-ID: <347294.c2400156172@nixpkgs.nixlore.dev>
In-Reply-To: <347294@nixpkgs.nixlore.dev>
References: <347294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347294#issuecomment-2400156172
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't really have more time to work on this right now so if someone happens to get to this before me I think the best course of action will just be to revert the commit that causes the problem, probably. Maybe could sneak it in with a 6.1.3 update. I'll try to grab it by the weekend if nobody else gets it.
