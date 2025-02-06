From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.boxx
Date: Thu, 06 Feb 2025 18:18:11 +0000
Message-ID: <379872.c2640655453@nixpkgs.nixlore.dev>
In-Reply-To: <379872@nixpkgs.nixlore.dev>
References: <379872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379872#issuecomment-2640655453
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

boxx was introduced as a dependency for bpycv, which is used with Blender. At least in my experience the latest version we used bpycv was Blender 3.6, which uses Python 3.10. Right now, internally, we are using bpycv as a pip package provisioned using Conda so I am not using the nixpkgs package anymore.

I am not against removing it along with the now leaf packages.
