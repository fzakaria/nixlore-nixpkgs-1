From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Linux kernels 2024-03-03
Date: Sun, 03 Mar 2024 17:18:20 +0000
Message-ID: <293052.c1975234929@nixpkgs.nixlore.dev>
In-Reply-To: <293052@nixpkgs.nixlore.dev>
References: <293052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293052#issuecomment-1975234929
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The mainline updates are literally noops: 

https://cdn.kernel.org/pub/linux/kernel/v6.x/ChangeLog-6.7.8 
https://cdn.kernel.org/pub/linux/kernel/v6.x/ChangeLog-6.6.20

Do we want to eat the rebuild cost for this?
