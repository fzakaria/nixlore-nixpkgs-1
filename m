From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/yazi: support plugins and flavors
Date: Thu, 04 Apr 2024 09:51:34 +0000
Message-ID: <295846.c2036719914@nixpkgs.nixlore.dev>
In-Reply-To: <295846@nixpkgs.nixlore.dev>
References: <295846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295846#issuecomment-2036719914
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you want to replace the module with a wrapper? Why is a wrapper preferred? I thought the wrapper will just become a mess. Those args in the wrapper can't be documented and discovered and no one knows how to use them without reading the code (I have seen enough examples). HM should implement their own module with plugins from nixpkgs.
