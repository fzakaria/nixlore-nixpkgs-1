From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mimikatz: init at 2.2.0-20220919
Date: Sat, 10 Feb 2024 15:08:21 +0000
Message-ID: <287796.r1873726527@nixpkgs.nixlore.dev>
In-Reply-To: <287796@nixpkgs.nixlore.dev>
References: <287796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287796#pullrequestreview-1873726527
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this package does nothing but copy the sources into `$out/share/mimikatz`? I was hoping to see some binaries after building `pkgsCross.mingwW64.mimikatz`.
