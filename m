From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [23.11] python311Packages.onnx: add patches for CVE-2024-27318 & CVE-2024-27319
Date: Thu, 14 Mar 2024 22:59:15 +0000
Message-ID: <295967.c1998615786@nixpkgs.nixlore.dev>
In-Reply-To: <295967@nixpkgs.nixlore.dev>
References: <295967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295967#issuecomment-1998615786
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this might fix might have an incompatibility with pytorch-pfn-extras (which we don't notice on unstable because it's already broken there) ... think it should be easy enough to patch...
