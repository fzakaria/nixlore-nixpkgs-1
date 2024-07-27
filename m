From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cmake: fix strictDeps
Date: Sat, 27 Jul 2024 14:57:29 +0000
Message-ID: <318226.c2254171210@nixpkgs.nixlore.dev>
In-Reply-To: <318226@nixpkgs.nixlore.dev>
References: <318226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318226#issuecomment-2254171210
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with the NIXPKGS_CMAKE_PREFIX_PATH approach as an interim solution.

I'm still waiting for the results on `pkgsCross.aarch64-multiplatform.glfw` (I keep getting stuck on gnutls tests; maybe I should've just used the modified cmake with glfw from master) but it's ok to merge before.

> @SomeoneSerge Are you planning to review https://github.com/NixOS/nixpkgs/pull/324545?

Yes, but I might not be able to do that before tomorrow

EDIT: @paparodeo  Impressive work, thanks
