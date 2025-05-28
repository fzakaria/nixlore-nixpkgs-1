From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/stalwart-mail: webadmin improperly configured
Date: Wed, 28 May 2025 21:36:46 +0000
Message-ID: <411351.c2917674825@nixpkgs.nixlore.dev>
In-Reply-To: <411351@nixpkgs.nixlore.dev>
References: <411351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411351#issuecomment-2917674825
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A fix for this should also be backported to 25.05, since I assume 0.12.x won't land there due to breaking changes

> Sadly removing the extra config node results in a infinite recursion.

I can try to take a look and see if there is a solution
