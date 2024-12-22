From: "osbm" <osbm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: torchvision version is not passing pythonRuntimeDepsCheck
Date: Sun, 22 Dec 2024 20:43:04 +0000
Message-ID: <367344.c2558592734@nixpkgs.nixlore.dev>
In-Reply-To: <367344@nixpkgs.nixlore.dev>
References: <367344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367344#issuecomment-2558592734
X-GitHub-Login: osbm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I actually was able to suppress my issue using the `dontCheckRuntimeDeps = true;` option. But the problem still remains.
