From: "rummik" <rummik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] godot_4{,-mono}: 4.3-stable -> 4.4-stable
Date: Thu, 06 Mar 2025 06:22:12 +0000
Message-ID: <387031.c2702920997@nixpkgs.nixlore.dev>
In-Reply-To: <387031@nixpkgs.nixlore.dev>
References: <387031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387031#issuecomment-2702920997
X-GitHub-Login: rummik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's really weird is changing `--export-release` to `--export-debug` in the `buildPhase` hook for the `pixelorama` package doesn't crash
