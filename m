From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linien: init at 1.0.0
Date: Sun, 03 Dec 2023 15:51:13 +0000
Message-ID: <269358.c1837522761@nixpkgs.nixlore.dev>
In-Reply-To: <269358@nixpkgs.nixlore.dev>
References: <269358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269358#issuecomment-1837522761
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I only attempt to build with the minimal requirements base from `setup.py`. If there's any specific dependencies I might have missed, you are very welcome to suggest.

Fair enough. Perhaps things changed upstream.

> I will remove it for now if this is the case.

Yes please - it doesn't make sense to add a package that we cannot even test, and doesn't fit running on NixOS.

> Unfortunately, I don't have red pitaya to test this. I can only test on the host platform if I can start the gui. If you have the hardware, you are welcome to test it and suggest changes.

That would be ideal, I'll update you if I get the chance to do so.
