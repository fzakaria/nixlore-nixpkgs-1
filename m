From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] azure-cli: 2.65.0 -> 2.66.0
Date: Tue, 12 Nov 2024 09:52:31 +0000
Message-ID: <355163.c2470076974@nixpkgs.nixlore.dev>
In-Reply-To: <355163@nixpkgs.nixlore.dev>
References: <355163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355163#issuecomment-2470076974
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> any reason to wait for branch off ?

Minor updates of azure-cli contain breaking changes, which are currently restricted.

> i thought something like azure-cli will need to be constantly backported

we don't do a lot of backporting, updates usually depend on python mass rebuilds that won't land in stable.

But I'm fine to get this in before the branch off if people prefer
