From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: quakespasm&ironwail [program rename req]
Date: Thu, 11 Apr 2024 03:01:48 +0000
Message-ID: <302065.c2048849695@nixpkgs.nixlore.dev>
In-Reply-To: <302065@nixpkgs.nixlore.dev>
References: <302065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302065#issuecomment-2048849695
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MissLavender-LQ Pinging the maintainers. @mikroskeem @necrophcodr

It'd probably be a simple mv in the postInstall sections of the scripts. In the meantime, you can run these commands to continue your testing.

`nix-shell -p ironwail.out --run 'quake -basedir /path/to/quake'`
`nix-shell -p quakespasm.out --run 'quake -basedir /path/to/quake'`
