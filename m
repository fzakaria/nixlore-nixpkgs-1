From: "Carlosjrlu" <Carlosjrlu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unknown Display 31" detected in latest kernel+wayland+nvidia
Date: Wed, 15 May 2024 07:20:37 +0000
Message-ID: <302059.c2111767020@nixpkgs.nixlore.dev>
In-Reply-To: <302059@nixpkgs.nixlore.dev>
References: <302059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302059#issuecomment-2111767020
X-GitHub-Login: Carlosjrlu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I started having this problem since I changed to unstable branch. The kernel param **initcall_blacklist=simpledrm_platform_driver_init** is the only thing that solved it for me.
I would prefer it to work oob without any drawbacks tho.
