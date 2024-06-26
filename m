From: "PassiveLemon" <PassiveLemon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wivrn: init at 0.19
Date: Wed, 26 Jun 2024 18:07:13 +0000
Message-ID: <316975.c2192327276@nixpkgs.nixlore.dev>
In-Reply-To: <316975@nixpkgs.nixlore.dev>
References: <316975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316975#issuecomment-2192327276
X-GitHub-Login: PassiveLemon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've encountered a problem.
It seems like literally every single security option causes asynchronous reprojection with the security wrapper to not work.

So its either hardened but no async repro, or not hardened but you get async repro.

I can disable all of the options if highPriority is enabled but do we really want to do that?
