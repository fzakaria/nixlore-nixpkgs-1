From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] openmpi: 4.1.6 -> 5.0.3
Date: Tue, 16 Jul 2024 19:02:25 +0000
Message-ID: <327438.c2231633834@nixpkgs.nixlore.dev>
In-Reply-To: <327438@nixpkgs.nixlore.dev>
References: <327438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327438#issuecomment-2231633834
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mpi4py requires a test to be disabled: https://github.com/NixOS/nixpkgs/pull/275796/commits/c2e58ed8de03d1146267299445ccd5c9d8fe0a6e
btw: mpi4py is the reason the openmpi update was blocked for so long. Otherwise, we could have merged the other PR 6 months ago.
