From: "prehonor" <prehonor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flutter develop always hard on nixos , help please
Date: Wed, 21 Feb 2024 08:08:59 +0000
Message-ID: <290354.c1956094592@nixpkgs.nixlore.dev>
In-Reply-To: <290354@nixpkgs.nixlore.dev>
References: <290354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290354#issuecomment-1956094592
X-GitHub-Login: prehonor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The CMakeLists.txt for Flutter on Linux seems to be missing the necessary header files. I manually added the following lines to include the directories:
include_directories("/usr/include/c++/v1/")
include_directories("/usr/include")
include_directories("/usr/lib64/clang/17/include")
This temporarily resolved the issue.
