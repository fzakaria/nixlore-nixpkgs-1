From: "luftmensch-luftmensch" <luftmensch-luftmensch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_fusuma_OLDVERSION_=E2=86=92_NEWVERSION?=
Date: Wed, 15 May 2024 10:05:57 +0000
Message-ID: <311882.c2112096024@nixpkgs.nixlore.dev>
In-Reply-To: <311882@nixpkgs.nixlore.dev>
References: <311882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311882#issuecomment-2112096024
X-GitHub-Login: luftmensch-luftmensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  By the way, fusuma now use yml file instead of yaml file as config file. now when I use HM service.fusuma.settings, it will generate a yaml file in .config, please update it to change it to a yml file. and when I use service.fusuma.enable = true; it wont be installed.

I guess that this should be addressed at home-manager repository as nixpkgs does not offer a fusuma service, as far as I rembember
