From: "Kropatz" <Kropatz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tetrio-desktop: 8.0.0 -> 9.0.0
Date: Tue, 26 Mar 2024 09:20:42 +0000
Message-ID: <296454.c2019910445@nixpkgs.nixlore.dev>
In-Reply-To: <296454@nixpkgs.nixlore.dev>
References: <296454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296454#issuecomment-2019910445
X-GitHub-Login: Kropatz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't that just set the default value though? It wouldn't do anything because it's unused.

edit: Oh you mean throw an error when the parameter is used in the package itself? I thought you meant it should throw an error when someone sets the parameter from outside.
