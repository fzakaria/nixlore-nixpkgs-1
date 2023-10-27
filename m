From: "naturallaw777" <naturallaw777@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS fails to build: iproute2-6.5.0/etc': No such file or directory
Date: Fri, 27 Oct 2023 17:04:05 +0000
Message-ID: <263445.c1783237294@nixpkgs.nixlore.dev>
In-Reply-To: <263445@nixpkgs.nixlore.dev>
References: <263445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263445#issuecomment-1783237294
X-GitHub-Login: naturallaw777
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@purcell thanks for thoughts on this... I don't have ```iproute2``` module explicitly in my ```configuration.nix```. Is there something I am missing regarding the logic?

Should I explicitly put the ```iproute2``` in my ```configuration.nix``` to force the update?
