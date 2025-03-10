From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `rstudioWrapper` Breaks On MacOS in `buildenv` unless it is alone
Date: Mon, 10 Mar 2025 19:46:28 +0000
Message-ID: <388770.c2711656595@nixpkgs.nixlore.dev>
In-Reply-To: <388770@nixpkgs.nixlore.dev>
References: <388770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388770#issuecomment-2711656595
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a small correction: this flake is not using `24.11`.
Since you didn't specify a branch, it's using the default branch of `github:NixOS/nixpkgs`, which is master.

If you wanted to use 24.11, you'd have to write `github:NixOS/nixpkgs/release-24.11` or `github:NixOS/nixpkgs/nixpkgs-24.11-darwin` (I don't know what the difference is)

Do note that we havent backported `rstduio` support to 24.11, so I recommend just using the `nixpkgs-unstable` branch instead.
