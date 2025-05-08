From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gst-python: fix darwin build
Date: Thu, 08 May 2025 10:52:31 +0000
Message-ID: <405195.c2862615351@nixpkgs.nixlore.dev>
In-Reply-To: <405195@nixpkgs.nixlore.dev>
References: <405195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405195#issuecomment-2862615351
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that this should ideally be `preInstallCheck` but our `installCheckPhase` is broken and does not run hooks.
