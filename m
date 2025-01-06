From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] subversion: remove obsolete Darwin cruft
Date: Mon, 06 Jan 2025 15:39:02 +0000
Message-ID: <371316.c2573367405@nixpkgs.nixlore.dev>
In-Reply-To: <371316@nixpkgs.nixlore.dev>
References: <371316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371316#issuecomment-2573367405
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`subversionClient` now builds. Since upstream is apparently switching to CMake, I just made the `./autogen.sh` unconditional for now.
