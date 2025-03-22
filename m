From: "paveloom" <paveloom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: eddie: depends on insecure Dotnet SDK
Date: Sat, 22 Mar 2025 09:36:29 +0000
Message-ID: <391996.c2745180873@nixpkgs.nixlore.dev>
In-Reply-To: <391996@nixpkgs.nixlore.dev>
References: <391996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391996#issuecomment-2745180873
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a known issue, and is actually related to `msbuild` depending on the old SDK. See issue https://github.com/NixOS/nixpkgs/issues/326335 and comments in the pull request https://github.com/NixOS/nixpkgs/pull/332532.
