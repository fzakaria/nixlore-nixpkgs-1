From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.jaxlib: fix #282184 and migrate to cuda redist packages
Date: Sat, 17 Feb 2024 02:20:21 +0000
Message-ID: <288857.c1949608224@nixpkgs.nixlore.dev>
In-Reply-To: <288857@nixpkgs.nixlore.dev>
References: <288857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288857#issuecomment-1949608224
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SomeoneSerge @GaetanLepage @ndl This fixes the CUDA jaxlib build, and is now ready for review. Let me know if you have any feedback!

~Only remaining TODO AFAIK is to get the aarch64-linux fetchAttrs hash.~

EDIT: thanks @GaetanLepage for the aarch64-linux hash!
