From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nixosTests.podman
Date: Sat, 16 Dec 2023 10:57:04 +0000
Message-ID: <274655.c1858789261@nixpkgs.nixlore.dev>
In-Reply-To: <274655@nixpkgs.nixlore.dev>
References: <274655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274655#issuecomment-1858789261
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisected to upstream commit https://github.com/containers/conmon/commit/6d88cb3672a3dceeb4b045a92dc4d4285c9f4efd.
Not sure what to make of that though..
