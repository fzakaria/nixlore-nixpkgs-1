From: "fare" <fare@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gerbil 0.18 cannot produce working executables on macOS
Date: Mon, 11 Dec 2023 17:02:39 +0000
Message-ID: <272967.c1850491905@nixpkgs.nixlore.dev>
In-Reply-To: <272967@nixpkgs.nixlore.dev>
References: <272967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272967#issuecomment-1850491905
X-GitHub-Login: fare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe `LD_LIBRARY_PATH` or some hack can help as a workaround, but we quite possibly need some magic linker flags to set the library path right when building `gsc` and the `bach` binary on mac. I don't have access to a mac at this point. Can you help? Maybe @drewc can.
