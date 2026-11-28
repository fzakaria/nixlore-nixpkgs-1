From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: allow for jobservers across multiple nix builds
Date: Sat, 28 Nov 2026 19:20:17 +0000
Message-ID: <314888.c7244468614@nixpkgs.nixlore.dev>
In-Reply-To: <314888@nixpkgs.nixlore.dev>
References: <314888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314888#issuecomment-7244468614
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi everyone, the spiritual successor of this change is in https://github.com/NixOS/nixpkgs/pull/594632 and other PRs. I intend to land them and adopt PSI in steve later on as it was mentioned (thanks!).

I settled on steve for dependency size reasons, but happy if people wants to provide alternative implementations for it.

I will close this for now and will let you follow the other PRs in the meantime.
