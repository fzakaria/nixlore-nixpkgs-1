From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python312 - ansible (problem during building)
Date: Fri, 22 Mar 2024 15:23:25 +0000
Message-ID: <298078.c2015335815@nixpkgs.nixlore.dev>
In-Reply-To: <298078@nixpkgs.nixlore.dev>
References: <298078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298078#issuecomment-2015335815
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Problem doesn't exists on python311


```
(python311.withPackages(ps: with ps; [ polars pip pytest ansible ]))

kamilcynk@nixos pip3 list | grep -iE 'ansible|polars|pip|pytest'
ansible                   9.3.0
ansible-pylibssh          1.1.0
pip                       23.3.1
polars                    0.20.15
pytest                    7.4.4
```
