From: "ChanceHarrison" <ChanceHarrison@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python312Packages.librespot
Date: Thu, 24 Oct 2024 12:31:37 +0000
Message-ID: <350243.c2435167638@nixpkgs.nixlore.dev>
In-Reply-To: <350243@nixpkgs.nixlore.dev>
References: <350243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350243#issuecomment-2435167638
X-GitHub-Login: ChanceHarrison
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding the environment variable at build-time doesn't seem to be enough, and something feels very wrong about polluting the user environment variables to get `zotify` or other dependent programs to actually run. It isn't clear to me what the "right" fix is.
