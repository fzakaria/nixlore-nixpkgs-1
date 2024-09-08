From: "a-kenji" <a-kenji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Avoid storing secret API keys in nix store in oink module
Date: Sun, 08 Sep 2024 09:15:16 +0000
Message-ID: <340376.c2336610995@nixpkgs.nixlore.dev>
In-Reply-To: <340376@nixpkgs.nixlore.dev>
References: <340376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340376#issuecomment-2336610995
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lunik1 
`sops-nix` has a [templating](https://github.com/Mic92/sops-nix?tab=readme-ov-file#templates) feature, which allows you to create
the whole file exactly for applications that don't think about security like this. That being said templating the config file just for secrets is not a great user experience and should just be fixed upstream if possible.
