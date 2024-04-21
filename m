From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rocmPackages, rocmPackages_5
Date: Sun, 21 Apr 2024 00:18:43 +0000
Message-ID: <305641.c2067823151@nixpkgs.nixlore.dev>
In-Reply-To: <305641@nixpkgs.nixlore.dev>
References: <305641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305641#issuecomment-2067823151
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to confirm that with that commit that updates CMake to 3.29.2 `rocmPackages.rccl` builds again.

I will leave this issue open until the relevant changes make it into unstable.
