From: "ruro" <ruro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildFHSEnv: PKG_CONFIG_PATH is not set properly
Date: Sat, 03 May 2025 09:01:15 +0000
Message-ID: <403540.c2848529911@nixpkgs.nixlore.dev>
In-Reply-To: <403540@nixpkgs.nixlore.dev>
References: <403540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/403540#issuecomment-2848529911
X-GitHub-Login: ruro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know, who is the maintainer for either `buildFHSEnv` or `pkg-config`. It looks like the `PKG_CONFIG_PATH` export was originally introduced in #14650 by @hrdinka, so he might have some insights. Also, pinging @Atemu and @K900 as the latest contributors to the relevant lines in `buildFHSEnv.nix`.
