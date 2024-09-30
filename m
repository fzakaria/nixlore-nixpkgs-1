From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-workspaces: 4.7.0.4312 -> 2024.8.5191
Date: Mon, 30 Sep 2024 18:09:06 +0000
Message-ID: <344875.c2383857312@nixpkgs.nixlore.dev>
In-Reply-To: <344875@nixpkgs.nixlore.dev>
References: <344875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344875#issuecomment-2383857312
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cool, just some missing dependencies:

libcrypto.so.1.1
liblttng-ust.so.0
libxcb-util.so.1
libGraphicsMagick++-Q16.so.12

I also agree with Dylan to use the latest distro package available.
