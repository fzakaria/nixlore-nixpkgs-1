From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] veridian: init at 0-unstable-2024-12-25
Date: Thu, 27 Feb 2025 09:08:08 +0000
Message-ID: <382957.r2647097029@nixpkgs.nixlore.dev>
In-Reply-To: <382957@nixpkgs.nixlore.dev>
References: <382957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382957#pullrequestreview-2647097029
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My main question is: why do all this patching?
Do you specifically need version 8.0 of sv-lang?
Do you need to disable mimalloc?
Maybe it's only a problem on other package distributors, and we don't need to handle it in nixpkgs.
