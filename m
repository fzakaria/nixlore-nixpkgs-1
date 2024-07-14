From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git-annex closure size on aarch64-darwin
Date: Sun, 14 Jul 2024 11:38:18 +0000
Message-ID: <314271.c2227313916@nixpkgs.nixlore.dev>
In-Reply-To: <314271@nixpkgs.nixlore.dev>
References: <314271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/314271#issuecomment-2227313916
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (@eclairevoyant I'm not sure this is related to darwin in any way.)

Couldn't repro on linux, closure size was ~100M. And the linked issue above seems to corroborate my assumption that it's darwin-specific.
