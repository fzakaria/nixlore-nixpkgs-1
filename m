From: "bernborgess" <bernborgess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix qt6 quick projects by also linking missing metatypes jsons
Date: Thu, 29 Jan 2026 11:01:16 +0000
Message-ID: <298345.c3816942960@nixpkgs.nixlore.dev>
In-Reply-To: <298345@nixpkgs.nixlore.dev>
References: <298345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298345#issuecomment-3816942960
X-GitHub-Login: bernborgess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Since they removed the `qt6.full` option [...]
> 
> I wondered why, and found this in the [release notes](https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes/rl-2511.section.md):
> 
> [...], and downstream projects should use `qtN.env` with the right set of packages.
> 

Interesting. How is it that again that you use the `qtN.env` in the flake?
