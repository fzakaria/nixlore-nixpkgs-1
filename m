From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: meta.mainProgram set to nonexisting executable for some packages
Date: Thu, 25 Apr 2024 08:07:09 +0000
Message-ID: <298509.c2076611574@nixpkgs.nixlore.dev>
In-Reply-To: <298509@nixpkgs.nixlore.dev>
References: <298509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298509#issuecomment-2076611574
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is also at least one package (`drawpile`) that has multiple executables but was affected by the treewide change anyway (fix in #306734)
