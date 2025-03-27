From: "Pleune" <Pleune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.hypothesis: HealthCheck.too_slow causes spurious test failures
Date: Thu, 27 Mar 2025 23:03:06 +0000
Message-ID: <393637.c2759742947@nixpkgs.nixlore.dev>
In-Reply-To: <393637@nixpkgs.nixlore.dev>
References: <393637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393637#issuecomment-2759742947
X-GitHub-Login: Pleune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do think it would be good to default to disabling these tests. Otherwise I think this error will happen at random to all packages that use hypothesis tests.
