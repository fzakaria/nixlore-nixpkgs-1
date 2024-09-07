From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nexusmods-app: 0.4.1 -> 0.6.1
Date: Sat, 07 Sep 2024 02:09:53 +0000
Message-ID: <331150.c2335001919@nixpkgs.nixlore.dev>
In-Reply-To: <331150@nixpkgs.nixlore.dev>
References: <331150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331150#issuecomment-2335001919
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Best we could do is maybe add a patch to the code that makes the configs and data directory be versioned or adds custom code to discard the old config if the version changed. But this would also need to be replicated by everyone else packaging it.

I can't imagine doing this unless upstream is really resistant to fixing it.  Might as well just send them the patch.
