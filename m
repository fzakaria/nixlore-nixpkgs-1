From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emscripten: pin to LLVM 19
Date: Fri, 02 Aug 2024 12:54:11 +0000
Message-ID: <331709.c2265339785@nixpkgs.nixlore.dev>
In-Reply-To: <331709@nixpkgs.nixlore.dev>
References: <331709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331709#issuecomment-2265339785
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry all -- given that CI was okay and it generally builds from tip of tree I thought we were gonna be okay. Also sorry for missing the whole convo last month about wanting to keep dependencies from using `_git`. 

I guess if we're still early enough in the release cycle that LLVM won't mind the occasional emscripten-required LLVM tip of tree patches backported in, I'll try to stay on that as needed to upstream as much as possible, and once we get to the part of the cycle where they're really focused on the next release, I might still have to backport some things to LLVM here via the staging cycle.
