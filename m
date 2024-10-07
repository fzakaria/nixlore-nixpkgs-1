From: "caronc" <caronc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python312Packages.apprise
Date: Mon, 07 Oct 2024 08:58:11 +0000
Message-ID: <346894.c2396328049@nixpkgs.nixlore.dev>
In-Reply-To: <346894@nixpkgs.nixlore.dev>
References: <346894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346894#issuecomment-2396328049
X-GitHub-Login: caronc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm curious what makes your environment unique as none of these tests need to be disabled in Fedora, or Rocky Linux which I personal package for (and it works great; tests run fine).  I know it's been adapted into Ubuntu/Debian as well by others. The Git runner also scores a successful/complete test run using the last 5 versions of Python before each commit is merged to master.

Are the tests ran in the Nixos environment running threaded/asynchronous instead of sequential? To achieve 99% code coverage with Apprise i need to dynamically reload modules and repair others pointing to the previously loaded one.

Thoughts?
