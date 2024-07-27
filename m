From: "MrQubo" <MrQubo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cannot pass in spaces with --add-flags with makeBinaryWrapper
Date: Sat, 27 Jul 2024 19:10:42 +0000
Message-ID: <330471.c2254230798@nixpkgs.nixlore.dev>
In-Reply-To: <330471@nixpkgs.nixlore.dev>
References: <330471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330471#issuecomment-2254230798
X-GitHub-Login: MrQubo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, we could add `--add-flag` as a workaround for now, but maybe it's better to wait for https://github.com/NixOS/nixpkgs/pull/318614.
