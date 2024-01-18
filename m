From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixops_plugged: attrset of nixops builds, with varying plugin sets included
Date: Thu, 18 Jan 2024 23:04:09 +0000
Message-ID: <281883.c1899357020@nixpkgs.nixlore.dev>
In-Reply-To: <281883@nixpkgs.nixlore.dev>
References: <281883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281883#issuecomment-1899357020
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have mixed feelings about this, because NixOps isn't subject to a lot of change. Did a plugin break?

The dependency pins in the forest of plugins are vulnerable to the constant flow of Python dependency changes.

In this case, `hetznercloud` is the problem, at a minimum -- I've no idea what breaks further, if that's fixed.
