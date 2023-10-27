From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] system-path: Deprecate `environment.defaultPackages` option
Date: Fri, 27 Oct 2023 07:21:55 +0000
Message-ID: <263295.c1782424992@nixpkgs.nixlore.dev>
In-Reply-To: <263295@nixpkgs.nixlore.dev>
References: <263295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263295#issuecomment-1782424992
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Fyi, a possible replacement for `defaultPackages` could be
> 
>     * [nixos/system-path: convert environment.systemPackages to an attrset #255086](https://github.com/NixOS/nixpkgs/pull/255086)
> 
> It also allows users to remove packages, without breaking existing configs.

That would be cool, but it's very far from ready, and we should still address the issue of installing packages which usually don't need to be there.
