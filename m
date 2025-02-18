From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: excalidraw_export: Does not build
Date: Tue, 18 Feb 2025 13:03:02 +0000
Message-ID: <382838.c2665656807@nixpkgs.nixlore.dev>
In-Reply-To: <382838@nixpkgs.nixlore.dev>
References: <382838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382838#issuecomment-2665656807
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package either needs to use `nodejs_20` or the `nan` dependency needs to be bumped to a later version. I'll make a PR.
