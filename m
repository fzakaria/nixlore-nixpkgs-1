From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llvmPackages should be more easily overridable
Date: Thu, 23 Jan 2025 22:14:53 +0000
Message-ID: <375431.c2611126507@nixpkgs.nixlore.dev>
In-Reply-To: <375431@nixpkgs.nixlore.dev>
References: <375431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375431#issuecomment-2611126507
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There seems to be some support for overriding with .override but it's not clear how to use it. You can't use:

That's correct. It does allow you to get an overridden llvmPackages, but only for things that are fed through the inputs. So you can't straightforwardly override libllvm's attrs in the way you want. It is possible, but it not straightforward, especially in various cross scenarios. It would be good to make it so.
