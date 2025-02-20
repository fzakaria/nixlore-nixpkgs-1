From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] openvscode-server: 1.88.1 -> 1.99.3
Date: Thu, 20 Feb 2025 13:11:53 +0000
Message-ID: <383648.c2671456884@nixpkgs.nixlore.dev>
In-Reply-To: <383648@nixpkgs.nixlore.dev>
References: <383648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383648#issuecomment-2671456884
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package needs darwin testing. I removed the hack, because the SDK update had been merged since, but I don't have a darwin machine for testing.

Custom dependency handling, because `fetchNpmDeps` doesn't seem to work properly with `npm cache`, likely due to `https://github.com/npm/cli/issues/ 5170`
