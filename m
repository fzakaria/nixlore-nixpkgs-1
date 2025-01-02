From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv.mkDerivation: patches with renames fail to apply
Date: Thu, 02 Jan 2025 21:05:08 +0000
Message-ID: <370363.c2568376736@nixpkgs.nixlore.dev>
In-Reply-To: <370363@nixpkgs.nixlore.dev>
References: <370363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370363#issuecomment-2568376736
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You need to update the hashes when you change fetcher.

I have.

unrelated but I also edited the original post to add installPhase, etc. it was previously a broken derivation.

> (I’m not 100% sure that patch(1) can handle renames, though, but I think it can?)

I haven't tried it with `patch` command, I was thinking git apply uses it under the hood. idk
