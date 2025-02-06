From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/version: validate system.stateVersion
Date: Thu, 06 Feb 2025 12:09:10 +0000
Message-ID: <351158.c2639648631@nixpkgs.nixlore.dev>
In-Reply-To: <351158@nixpkgs.nixlore.dev>
References: <351158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351158#issuecomment-2639648631
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It would be ironic if it was now too large to accept for that reason (but of course reviewers are not monolithic).

I'm not personally worried about complexity if it's worth it - however, beginners are the most likely to mess up the version, and they really need a good error message. Setting the `check` function in `mkOptionType` doesn't provide a clear enough error message IMO. (I mean they probably still won't read the message even though there's now _three_ places warning them to not change stateVersion, but, I still say it's worth having the error.)
