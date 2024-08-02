From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Migrate packages away from "python setup.py test"
Date: Fri, 02 Aug 2024 20:04:50 +0000
Message-ID: <331159.c2266062969@nixpkgs.nixlore.dev>
In-Reply-To: <331159@nixpkgs.nixlore.dev>
References: <331159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331159#issuecomment-2266062969
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And some more that call `python nix_run_setup test`:

- flent @mmlb
- python3Packages.dlib @christopherpoole
- python3Packages.liblarch @oyren
  -  https://github.com/NixOS/nixpkgs/pull/331098
- python3Packages.dogtail
