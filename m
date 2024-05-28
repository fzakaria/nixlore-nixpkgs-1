From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_git: update to 19.0.0-unstable-2024-06-12
Date: Tue, 28 May 2024 06:11:21 +0000
Message-ID: <304141.c2134417812@nixpkgs.nixlore.dev>
In-Reply-To: <304141@nixpkgs.nixlore.dev>
References: <304141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304141#issuecomment-2134417812
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pinpoined the issue being a part of when I [commonified LLVM](https://github.com/NixOS/nixpkgs/commit/dc4d5c21937ec81d41e0211d74d6e562955bf5be#diff-ba04eed4b6799d1eef9fb33b5210a045f4cb584f51399b9d1d1899bc8d2fcc82R88-R92). I fixed the issue.
