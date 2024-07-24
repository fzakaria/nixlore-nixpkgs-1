From: "ahydronous" <ahydronous@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: linuxKernels.packages.linux_bore
Date: Wed, 24 Jul 2024 13:45:15 +0000
Message-ID: <324859.c2247983279@nixpkgs.nixlore.dev>
In-Reply-To: <324859@nixpkgs.nixlore.dev>
References: <324859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324859#issuecomment-2247983279
X-GitHub-Login: ahydronous
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For extra clarification: this scheduler massively improves responsiveness / latency under load:
(BORE is the old CFS scheduler with BORE tweaks, this package concerns EEVDF-BORE afaik)

![image](https://github.com/user-attachments/assets/9793d572-b7e2-40e7-a673-0dd608164eee)
