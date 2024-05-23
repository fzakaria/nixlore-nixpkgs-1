From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cutter: fix build error caused by pyside 6.7.0
Date: Thu, 23 May 2024 19:58:33 +0000
Message-ID: <313786.c2127922365@nixpkgs.nixlore.dev>
In-Reply-To: <313786@nixpkgs.nixlore.dev>
References: <313786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313786#issuecomment-2127922365
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So should we instead be applying https://code.qt.io/cgit/pyside/pyside-setup.git/patch/?id=4f9a20e3635f4f0957e0774588b1d9156e88a572 to our `pyside`?
