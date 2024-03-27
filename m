From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] default-gcc-version: 12 -> 13 if stdenv.isDarwin
Date: Wed, 27 Mar 2024 19:28:33 +0000
Message-ID: <284165.c2023803831@nixpkgs.nixlore.dev>
In-Reply-To: <284165@nixpkgs.nixlore.dev>
References: <284165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284165#issuecomment-2023803831
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I haven't misread the new failures count (which is now 13), the GCC bump on aarch64-darwin is pretty safe.

I don't think it's necessary to have a jobset run on x86_64-darwin: GCC and GFortran are officially supported there, it's even less likely to break than on aarch64-darwin.
