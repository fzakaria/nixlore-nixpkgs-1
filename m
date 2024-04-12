From: "ashuramaruzxc" <ashuramaruzxc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sweethome3d.application: 7.2 -> 7.3
Date: Fri, 12 Apr 2024 14:13:09 +0000
Message-ID: <303120.c2051843493@nixpkgs.nixlore.dev>
In-Reply-To: <303120@nixpkgs.nixlore.dev>
References: <303120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303120#issuecomment-2051843493
X-GitHub-Login: ashuramaruzxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edwtjo
@bigshaq9999 
Seems to be broken on both `x86_64-linux` and `aarch64-linux`.
On x86_64-linux it loads but seems to have problem with opengl in general(nvidia gpu)
On aarch64-linux(raspbi5 8gb) stuck on loading because there's no `gluegen-rt` shared library
[x86_64-linux.log](https://github.com/NixOS/nixpkgs/files/14959861/log.txt)
[aarch-64-linux.log](https://github.com/NixOS/nixpkgs/files/14959884/log.txt)
