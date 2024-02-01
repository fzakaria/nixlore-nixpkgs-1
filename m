From: "hellwolf" <hellwolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-fhs-userenv-bubblewrap: Bind symlinks as symlinks in `/etc`
Date: Thu, 01 Feb 2024 10:04:31 +0000
Message-ID: <267504.c1920955369@nixpkgs.nixlore.dev>
In-Reply-To: <267504@nixpkgs.nixlore.dev>
References: <267504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267504#issuecomment-1920955369
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as an example, /etc/mtab is 0 byte (invalid with ro-bind) currently.

![image](https://github.com/NixOS/nixpkgs/assets/186660/888b0169-992d-4e3a-8779-96ef64ec6a38)
