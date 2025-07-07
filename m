From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/sddm: sddm fails to launch when built with ca-derivations
Date: Mon, 07 Jul 2025 12:31:09 +0000
Message-ID: <416198.c3044856859@nixpkgs.nixlore.dev>
In-Reply-To: <416198@nixpkgs.nixlore.dev>
References: <416198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416198#issuecomment-3044856859
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's very likely the CA rewriting is not rewriting QStrings, which are UTF-16. Don't expect Qt stuff to work correctly under CA.
