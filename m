From: "soopyc" <soopyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anubis: 1.15.2 -> 1.16.0
Date: Thu, 10 Apr 2025 08:30:51 +0000
Message-ID: <397605.c2791977514@nixpkgs.nixlore.dev>
In-Reply-To: <397605@nixpkgs.nixlore.dev>
References: <397605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397605#issuecomment-2791977514
X-GitHub-Login: soopyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

was going to update this but you beat me to the punch :p

regardless, anubis 1.16 removed most generated assets from the repository, so there are additional prebuild steps to be done. see [upstream docs](https://anubis.techaro.lol/docs/developer/building-anubis) for additional dependencies.
