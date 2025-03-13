From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchpypi fail with curl 404
Date: Thu, 13 Mar 2025 15:32:03 +0000
Message-ID: <369009.c2721676764@nixpkgs.nixlore.dev>
In-Reply-To: <369009@nixpkgs.nixlore.dev>
References: <369009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369009#issuecomment-2721676764
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> trying https://files.pythonhosted.org/packages/source/t/tortoise-orm/tortoise-orm-0.23.0.tar.gz

The pname needs an underscore. see https://pypi.org/project/tortoise-orm/#files

same for https://pypi.org/project/git-aggregator/#files 

and same for https://pypi.org/project/PyQt5-sip/#files
