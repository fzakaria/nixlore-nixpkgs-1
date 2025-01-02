From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv.mkDerivation: patches with renames fail to apply
Date: Thu, 02 Jan 2025 21:02:20 +0000
Message-ID: <370363.c2568373660@nixpkgs.nixlore.dev>
In-Reply-To: <370363@nixpkgs.nixlore.dev>
References: <370363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370363#issuecomment-2568373660
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need to update the hashes when you change fetcher.

(I’m not 100% sure that `patch(1)` can handle renames, though, but I think it can?)
