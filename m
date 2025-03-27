From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.hypothesis: HealthCheck.too_slow causes spurious test failures
Date: Thu, 27 Mar 2025 23:15:42 +0000
Message-ID: <393637.c2759767338@nixpkgs.nixlore.dev>
In-Reply-To: <393637@nixpkgs.nixlore.dev>
References: <393637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393637#issuecomment-2759767338
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, the idea would then be to have a setupHook for our hypothesis package that activates the CI profile.
