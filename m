From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceph: 18.2.0 -> 18.2.1
Date: Tue, 30 Jan 2024 00:08:14 +0000
Message-ID: <281474.c1915802127@nixpkgs.nixlore.dev>
In-Reply-To: <281474@nixpkgs.nixlore.dev>
References: <281474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281474#issuecomment-1915802127
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Strangely, ceph builds for me on `aarch64-linux` but the NixOS tests fail due to missing python modules on some services.
