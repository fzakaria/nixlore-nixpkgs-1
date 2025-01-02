From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains.idea-community: fix build
Date: Thu, 02 Jan 2025 20:12:44 +0000
Message-ID: <370350.c2568315669@nixpkgs.nixlore.dev>
In-Reply-To: <370350@nixpkgs.nixlore.dev>
References: <370350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370350#issuecomment-2568315669
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMO instead of creating this "generic" builder, you should just use `kotlin.overrideAttrs { version = ...; src = ...; }`

if you update the `kotlin` derivation to use `finalAttrs`, it's going to be even simpler, since you don't have to repeat the url.
