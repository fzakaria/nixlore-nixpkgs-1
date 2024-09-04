From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iptables: add `meta.mainProgram`
Date: Wed, 04 Sep 2024 01:38:55 +0000
Message-ID: <339332.c2327741431@nixpkgs.nixlore.dev>
In-Reply-To: <339332@nixpkgs.nixlore.dev>
References: <339332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339332#issuecomment-2327741431
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I also think that the most used program is absolutely going to be `iptables`,

I'd say a highly common usecase would be to also use `ip6tables`.



> people can just specify the path to the binary they want if it isn't `iptables`, and it makes it easier for people making scripts to be able to use `lib.getExe`.

They can use `lib.getExe' pkgs.iptables "iptables"` already
