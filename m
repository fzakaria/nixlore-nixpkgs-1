From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: remove nsight-systems from cuda 10
Date: Sat, 20 Jan 2024 01:43:33 +0000
Message-ID: <282170.c1901578016@nixpkgs.nixlore.dev>
In-Reply-To: <282170@nixpkgs.nixlore.dev>
References: <282170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282170#issuecomment-1901578016
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also why does this only impact CUDA 10?

AFAIK it does not, we are also removing libstdc++ for CUDA 11 a few lines down.
