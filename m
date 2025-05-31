From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: regenerate package set based on current config
Date: Sat, 31 May 2025 00:25:53 +0000
Message-ID: <412513.c2923784789@nixpkgs.nixlore.dev>
In-Reply-To: <412513@nixpkgs.nixlore.dev>
References: <412513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412513#issuecomment-2923784789
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

I think is better to do : 

`maintainers = [ lib.maintainers.evenbrenden ];` to `maintainers = [ ];`

Best Regards
