From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport 25.05] [python3Packages.]ruff: 0.11.10 -> 0.11.13
Date: Sun, 29 Jun 2025 22:44:41 +0000
Message-ID: <421101.c3017221977@nixpkgs.nixlore.dev>
In-Reply-To: <421101@nixpkgs.nixlore.dev>
References: <421101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421101#issuecomment-3017221977
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GaetanLePage one of those failing packages has flaky tests (mcp?), and the rest depend on that package. I observe similar failures when building, but rerunning nixpkgs-review makes them pass
