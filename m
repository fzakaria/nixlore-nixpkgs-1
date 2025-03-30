From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pnpm.fetchDeps: doesn't work for cross compiling
Date: Sun, 30 Mar 2025 20:28:37 +0000
Message-ID: <394625.c2764732001@nixpkgs.nixlore.dev>
In-Reply-To: <394625@nixpkgs.nixlore.dev>
References: <394625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394625#issuecomment-2764732001
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, it is somewhat expected. Most of the cross-compile infrastructure is not cached.
