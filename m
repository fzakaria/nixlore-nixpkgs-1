From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nodejs: use ninja for build
Date: Sun, 28 Jul 2024 21:05:56 +0000
Message-ID: <327653.c2254646166@nixpkgs.nixlore.dev>
In-Reply-To: <327653@nixpkgs.nixlore.dev>
References: <327653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327653#issuecomment-2254646166
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Hydra macOS builders have the sandbox turned off, so if we want to stop the Node.js packages being so flaky on them we’ll need to figure out what’s going on there.
