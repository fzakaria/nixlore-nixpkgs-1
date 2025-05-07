From: "cameronyule" <cameronyule@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages.lldb: use debugserver on Darwin
Date: Wed, 07 May 2025 16:17:59 +0000
Message-ID: <374846.c2859204595@nixpkgs.nixlore.dev>
In-Reply-To: <374846@nixpkgs.nixlore.dev>
References: <374846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374846#issuecomment-2859204595
X-GitHub-Login: cameronyule
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the pointer – I've now seen the prior discussions in #17406 and #18420.

Installing Xcode and obtaining the Apple-signed `debugserver` seems like the path of least resistance.
