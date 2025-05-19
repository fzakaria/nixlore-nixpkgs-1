From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] openvscode-server: 1.88.1 -> 1.99.3
Date: Mon, 19 May 2025 15:05:28 +0000
Message-ID: <383648.c2891374329@nixpkgs.nixlore.dev>
In-Reply-To: <383648@nixpkgs.nixlore.dev>
References: <383648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383648#issuecomment-2891374329
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disregarding directories without `package-lock.json` in https://github.com/NixOS/nixpkgs/pull/383648/commits/48a57b346f0611094ba98b1e3b0b879541587678 seems to not adversely affect the build and I believe it should fix the inconsistent FOD hashes.
