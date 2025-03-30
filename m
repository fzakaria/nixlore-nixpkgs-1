From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpsd: set rundir deterministically for reproducible builds
Date: Sun, 30 Mar 2025 09:49:02 +0000
Message-ID: <394335.c2764478003@nixpkgs.nixlore.dev>
In-Reply-To: <394335@nixpkgs.nixlore.dev>
References: <394335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394335#issuecomment-2764478003
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Idea: change the patch to set /run or /var/run based on nixpkgs stdenv.*Platform values (or something) instead of letting the upstream build system decide?
