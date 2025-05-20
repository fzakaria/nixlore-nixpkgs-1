From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: libapparmor
Date: Tue, 20 May 2025 11:30:13 +0000
Message-ID: <409032.c2893999625@nixpkgs.nixlore.dev>
In-Reply-To: <409032@nixpkgs.nixlore.dev>
References: <409032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409032#issuecomment-2893999625
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually with `doCheck = false` the problem does appears to go away - `/nix/store/ilcamyc84za2sjkmbbscwn095x6n6hk3-libapparmor-4.1.0/lib/python3.12/site-packages/LibAppArmor/__pycache__/LibAppArmor.cpython-312.pyc` is indeed still there, but presumably with a different moddate (not sure how to get that)
