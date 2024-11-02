From: "nipeharefa" <nipeharefa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deepsource: init at 0.8.6
Date: Sat, 02 Nov 2024 08:56:00 +0000
Message-ID: <324286.c2452926007@nixpkgs.nixlore.dev>
In-Reply-To: <324286@nixpkgs.nixlore.dev>
References: <324286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324286#issuecomment-2452926007
X-GitHub-Login: nipeharefa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I mean this commit [ac356ed](https://github.com/NixOS/nixpkgs/commit/ac356ed3e03407aeaa7644eaba4978be0d78a063) contains change from the other commit, and the order is wrong

Hi @Aleksanaa , I have pulled the latest changes from the master branch and ran the command 
```
nix-instantiate --eval maintainers/scripts/check-maintainers-sorted.nix
"all good!"
```
is there anything else I need to adjust?
