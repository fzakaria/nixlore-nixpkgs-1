From: "RungeCC" <RungeCC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can not open Mathematica's documentation file
Date: Sun, 19 May 2024 23:50:08 +0000
Message-ID: <312742.c2119457448@nixpkgs.nixlore.dev>
In-Reply-To: <312742@nixpkgs.nixlore.dev>
References: <312742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312742#issuecomment-2119457448
X-GitHub-Login: RungeCC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There is a difference here - I have kde-open reporting kioclient 5.27.10 here. Is it possible for you to test if the issue persists with this version of kde-open?

I tried to test this through `nix-shell -p libsForQt5.kde-cli-tools` and now `kde-open --version` gives me `kioclient 5.27.11` (I don't know how to get version `5.27.10`), now (open `mathematica` in that shell) `SystemOpen` and `F1` both work as expected. So it seems that `kioclient@6.0.4` is incompatible with the `libQt` bundled with `mathematica`?
