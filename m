From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] luaPackages, vimPlugins: update on 2024-09-24
Date: Mon, 23 Sep 2024 16:43:52 +0000
Message-ID: <343814.c2368820727@nixpkgs.nixlore.dev>
In-Reply-To: <343814@nixpkgs.nixlore.dev>
References: <343814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343814#issuecomment-2368820727
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And that error isn't thrown by neotest 5.4.1 with this package set update?

No, I was testing pulling stuff out to get plugin working again, reverting the vimPlugin bump fixed it for me. 

> Does it affect other filetypes than c#? Asking, so we can rule out that it's because of a parser update or a bug in a neotest adapter.

I only tested against C#. I can try a java project I recently had to run tests on.
