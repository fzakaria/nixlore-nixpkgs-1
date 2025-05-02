From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libepoxy: propagate buildInputs
Date: Fri, 02 May 2025 22:10:27 +0000
Message-ID: <403479.c2848200631@nixpkgs.nixlore.dev>
In-Reply-To: <403479@nixpkgs.nixlore.dev>
References: <403479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403479#issuecomment-2848200631
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, i suspect this is another one of the SDL fallouts - qemu previously had libGL/libX11 as it was (incorrectly) being propagated from SDL2, and since that propagation was removed the libepoxy stuff came to light. I'll take a look tomorrow.
