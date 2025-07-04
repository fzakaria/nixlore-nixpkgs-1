From: "importantblimp" <importantblimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ollama: Fix race condition with AMD GPU driver on boot
Date: Fri, 04 Jul 2025 09:38:23 +0000
Message-ID: <422355.c3035217618@nixpkgs.nixlore.dev>
In-Reply-To: <422355@nixpkgs.nixlore.dev>
References: <422355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422355#issuecomment-3035217618
X-GitHub-Login: importantblimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change works but, as noted in the commit, it requires other changes to the users config.

We don't know that the user needs the `amdgpu` driver. They might need the `radeon` one, or they may be using proprietary drivers.
What's the standard practice in cases like this? To add an option?
I'd appreciate your advice @abysssol
