From: "eryngion" <eryngion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] qt5: cross compile with a clean separation of build and host binaries
Date: Wed, 10 Jan 2024 07:27:03 +0000
Message-ID: <267311.c1884319802@nixpkgs.nixlore.dev>
In-Reply-To: <267311@nixpkgs.nixlore.dev>
References: <267311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267311#issuecomment-1884319802
X-GitHub-Login: eryngion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Izorkin can you check that your configuration with `environment.noXlibs = true` still builds correctly on this branch and show me how to reproduce the problem if it fails? Thanks.
