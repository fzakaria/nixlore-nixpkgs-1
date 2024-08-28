From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nexusmods-app: 0.4.1 -> 0.6.1
Date: Wed, 28 Aug 2024 15:04:04 +0000
Message-ID: <331150.c2315620037@nixpkgs.nixlore.dev>
In-Reply-To: <331150@nixpkgs.nixlore.dev>
References: <331150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331150#issuecomment-2315620037
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MattSturgeon it looks like it's still trying to use `pname = "Avalonia"; version = "11.1.0-rc1";` from nuget.

I have some changes that will force it to use packages from nixpkgs instead of nuget.  We may also need to upgrade Avalonia.  I'll get that other PR updated soon and maybe test this myself.
