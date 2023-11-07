From: "dotemup" <dotemup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wsjtx, js8call: unvendor hamlib
Date: Tue, 07 Nov 2023 23:36:20 +0000
Message-ID: <265897.c1800424468@nixpkgs.nixlore.dev>
In-Reply-To: <265897@nixpkgs.nixlore.dev>
References: <265897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265897#issuecomment-1800424468
X-GitHub-Login: dotemup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @dotemup Glad we are making some progress!

Definitely heading the in the right direction @mattmelling 

> Yes, it's not clear where the wsjtx superbuild is getting that from. I've reached out to the wsjtx-devel list to see if there is a more up-to-date repo we can pull from.

Did some digging, the superbuild appears to be using the 'integration' tag/branch from bsomervi's git repo renamed to the 4.5.x version? There is the CMakeLists in the tarball for mostly how it was built still trying to piece it all together. I'll attach the file from the 2.6.1 superbuild version so maybe someone smarter than me can figure out the best path forward for a way to do it in nix.
[CMakeLists.txt](https://github.com/NixOS/nixpkgs/files/13290112/CMakeLists.txt)

There's definitely some oddities between static and shared libraries.
