From: "youwen5" <youwen5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hyprland: doesn't launch on Asahi Linux due to libgbm
Date: Fri, 17 Jan 2025 04:50:32 +0000
Message-ID: <374408.c2597430095@nixpkgs.nixlore.dev>
In-Reply-To: <374408@nixpkgs.nixlore.dev>
References: <374408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374408#issuecomment-2597430095
X-GitHub-Login: youwen5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As expected, it was not working on Apple Silicon without reverting the patch in question. Will send a PR soon.
