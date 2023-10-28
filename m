From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Armagetronad Segmentation fault
Date: Sat, 28 Oct 2023 23:42:38 +0000
Message-ID: <263244.c1783943773@nixpkgs.nixlore.dev>
In-Reply-To: <263244@nixpkgs.nixlore.dev>
References: <263244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263244#issuecomment-1783943773
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've reported this crash upstream to get a better handle on it. In the meantime the PR should fix it by disabling the memory manager.
