From: "arjan-s" <arjan-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add nixos/ly module and package update
Date: Fri, 07 Jun 2024 07:32:35 +0000
Message-ID: <297434.c2154262024@nixpkgs.nixlore.dev>
In-Reply-To: <297434@nixpkgs.nixlore.dev>
References: <297434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297434#issuecomment-2154262024
X-GitHub-Login: arjan-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we have any idea of what could be causing this or is it still yet to be determined?

Yes, I documented the reason in this comment: https://github.com/NixOS/nixpkgs/pull/297434#issuecomment-2113323877
We don't have a solution yet though since ly seems to require the user session to be started (tested by you).
I haven't had time myself to further dive into it, but I'm hoping I will soon.
