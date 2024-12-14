From: "JohannesEbke" <JohannesEbke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Kernel updates for 2024-12-09
Date: Sat, 14 Dec 2024 21:44:38 +0000
Message-ID: <363839.c2543353227@nixpkgs.nixlore.dev>
In-Reply-To: <363839@nixpkgs.nixlore.dev>
References: <363839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363839#issuecomment-2543353227
X-GitHub-Login: JohannesEbke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

adding to that, we bisected non-functioning of cloud-hypervisor to the commit [83d123e27623713dd69eed2569eacf5f1b3c9033](https://github.com/gregkh/linux/commit/83d123e27623713dd69eed2569eacf5f1b3c9033)
