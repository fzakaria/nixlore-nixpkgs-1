From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avalonia: 11.0.11 -> 11.3.2
Date: Mon, 07 Jul 2025 12:15:50 +0000
Message-ID: <423073.c3044786800@nixpkgs.nixlore.dev>
In-Reply-To: <423073@nixpkgs.nixlore.dev>
References: <423073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423073#issuecomment-3044786800
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried to test it with nexusmods-app where I uncommented [avalonia](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ne/nexusmods-app/package.nix#L47), but it still used version 11.3.0.0 instead of this package, I'm not sure how to test it :/

Unfortunately there's no easy way to test it right now.  I'm working on a change to use it in various avalonia-based packages (like `nexusmods-app`), but as you discovered, it requires overriding versions, etc.

The upside is I'm fairly certain nobody is actually using it :)
