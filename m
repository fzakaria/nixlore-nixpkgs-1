From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Branch `nixpkgs-25.05-darwin` use 25.11 version while build
Date: Thu, 22 May 2025 18:18:45 +0000
Message-ID: <409677.c2902162479@nixpkgs.nixlore.dev>
In-Reply-To: <409677@nixpkgs.nixlore.dev>
References: <409677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409677#issuecomment-2902162479
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why it would start happening yesterday is simple, that's when nix-darwin updated to a 25.11 nixpkgs: https://github.com/nix-darwin/nix-darwin/commit/e2676937faf868111dcea6a4a9cf4b6549907c9d

So you need to find some way to use nix-darwin 25.05. Unfortunately I can't really help you there, never used nix-darwin.
