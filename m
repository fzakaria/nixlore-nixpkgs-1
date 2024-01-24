From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Perlless Activation
Date: Wed, 24 Jan 2024 14:18:31 +0000
Message-ID: <270727.c1908222934@nixpkgs.nixlore.dev>
In-Reply-To: <270727@nixpkgs.nixlore.dev>
References: <270727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270727#issuecomment-1908222934
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The sysusers module doesn't respect yet the [users.users.\<name\>.password](https://search.nixos.org/options?channel=23.11&show=users.users.%3Cname%3E.password&from=0&size=50&sort=relevance&type=packages&query=users.users.%3Cname%3E.password) option.

I know it is insecure but I like this option for debugging VMs and noticed it broke.
