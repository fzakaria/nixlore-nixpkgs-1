From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mounting /run/etc-metadata fails with overlay based `/etc`
Date: Fri, 02 May 2025 09:57:10 +0000
Message-ID: <340511.c2846833659@nixpkgs.nixlore.dev>
In-Reply-To: <340511@nixpkgs.nixlore.dev>
References: <340511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340511#issuecomment-2846833659
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can reproduce, also running tmpfs on /
(nixos master from yesterday)
