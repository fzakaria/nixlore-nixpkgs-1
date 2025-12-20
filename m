From: "cidkidnix" <cidkidnix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fex: init module
Date: Sat, 20 Dec 2025 04:14:50 +0000
Message-ID: <379544.c3677356782@nixpkgs.nixlore.dev>
In-Reply-To: <379544@nixpkgs.nixlore.dev>
References: <379544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379544#issuecomment-3677356782
X-GitHub-Login: cidkidnix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turning off the forwarded libraries (`forwardedLibraries = lib.mkForce {}`) (this breaks OpenGL) and exporting `VK_ICD_FILENAMES` to point to their x86_64 counterparts does make vulkan work (somewhat, vkgears from `mesa-demos` just hangs, but vkcube from `vulkan-tools` works fine)
