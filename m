From: "ners" <ners@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: replace broken udev paths with systemd
Date: Tue, 21 Nov 2023 14:10:55 +0000
Message-ID: <268718.c1820998753@nixpkgs.nixlore.dev>
In-Reply-To: <268718@nixpkgs.nixlore.dev>
References: <268718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268718#issuecomment-1820998753
X-GitHub-Login: ners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NickCao excellent point. On closer look, I discovered that all instances where I initially used eudev, already had systemd as a dependency.
