From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-24.05] lockbook: init at 0.9.15
Date: Sun, 15 Dec 2024 17:21:15 +0000
Message-ID: <365062.c2543955849@nixpkgs.nixlore.dev>
In-Reply-To: <365062@nixpkgs.nixlore.dev>
References: <365062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365062#issuecomment-2543955849
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems there were just all backport labels, including staging *and* release, randomly added in #365062.

This has been backported to 24.11 already, imho this is enough given that we'd need to jump some hoops for 24.05 first.
