From: "repparw" <repparw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] opencode: 0.0.52 -> 0.1.194
Date: Mon, 30 Jun 2025 21:22:39 +0000
Message-ID: <419604.c3020810301@nixpkgs.nixlore.dev>
In-Reply-To: <419604@nixpkgs.nixlore.dev>
References: <419604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419604#issuecomment-3020810301
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I lost what you had done with -tui with all the rebases haha, would you mind pushing that to another branch?

I think either we should have a way of exposing both to $out, or build first the -tui and use it as an input for opencode.

Maybe as a dependency in run-time? see buildInputs vs nativeBuildInputs
