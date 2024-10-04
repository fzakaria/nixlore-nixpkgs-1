From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: homepage-dashboard: cache dir is not cleared upon version upgrade
Date: Fri, 04 Oct 2024 22:53:52 +0000
Message-ID: <346016.c2394765893@nixpkgs.nixlore.dev>
In-Reply-To: <346016@nixpkgs.nixlore.dev>
References: <346016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346016#issuecomment-2394765893
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Honestly I argue that if upstream doesn't fix it we should not support the package (unless there is really, really high demand). nixpkgs already has to do a lot of extra work to make things work, in some cases having to compensate for bad upstream code. I'm just personally against nixpkgs having to always take that burden and maintain it
