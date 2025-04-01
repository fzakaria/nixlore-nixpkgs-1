From: "RdrSeraphim" <RdrSeraphim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vpkedit: init at 4.4.2
Date: Tue, 01 Apr 2025 03:04:31 +0000
Message-ID: <391455.c2767942123@nixpkgs.nixlore.dev>
In-Reply-To: <391455@nixpkgs.nixlore.dev>
References: <391455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391455#issuecomment-2767942123
X-GitHub-Login: RdrSeraphim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just discovered that #326999 exists, which builds from source. It's behind a couple minor versions but I've made some adjustments to handle the vendored dependencies without cmake trying to fetch repos on its own.
