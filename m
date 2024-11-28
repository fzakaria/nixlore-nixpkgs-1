From: "Gurjaka" <Gurjaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.qtile-bonsai: init at 0.4.0
Date: Thu, 28 Nov 2024 11:37:42 +0000
Message-ID: <356700.c2505913199@nixpkgs.nixlore.dev>
In-Reply-To: <356700@nixpkgs.nixlore.dev>
References: <356700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356700#issuecomment-2505913199
X-GitHub-Login: Gurjaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `python3Packages` refers to the default package set using the default Python interpreter (currently 3.12) while `python312Packages` specifically refers to Python 3.12. It's preferred to specifically indicate the used Python version in the commit and PR title, because it shows reviewers exactly which version of Python you're using and makes sure that they will use the same version to test your package. It also allows @ofborg to build your package as a part of CI.
> 
> Quoting https://nixos.org/manual/nixpkgs/unstable/#contributing-guidelines (emphasis mine):
> 
> > Commit names of Python libraries should reflect that they are Python libraries, so write for example python311Packages.numpy: 1.11 -> 1.12. **It is highly recommended to specify the current default version to enable automatic build by ofborg.** Note that pythonPackages is an alias for python27Packages.

Thanks for detailed answer, I changed everything, and I guess we are ready to be merged!
