From: "naturallaw777" <naturallaw777@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fail2ban error "name 'null' is not defined"
Date: Thu, 26 Oct 2023 02:33:17 +0000
Message-ID: <263433.c1780321593@nixpkgs.nixlore.dev>
In-Reply-To: <263433@nixpkgs.nixlore.dev>
References: <263433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263433#issuecomment-1780321593
X-GitHub-Login: naturallaw777
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks so much @fin444 for the help! Yes, it is quite curious. 

It is also quite interesting that you are using the older nix 2.17.1. As, I think mine was running fine under that nix version. However, when I updated to the latest versioning of all nixpkgs, then the error appeared. 

I have tried removing the module and running rebuild switch then adding it back and then run rebuild switch and the error still persists.
