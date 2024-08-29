From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue: superfluous use of `pname`
Date: Thu, 29 Aug 2024 18:30:19 +0000
Message-ID: <277994.c2318581167@nixpkgs.nixlore.dev>
In-Reply-To: <277994@nixpkgs.nixlore.dev>
References: <277994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277994#issuecomment-2318581167
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've personally treated it as an exception; eventually we may even want to make it easier to normalise already so that package names with underscores, etc. can avoid having to write those out twice.
