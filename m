From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chromium: fix ANGLE vulkan backend on NixOS
Date: Thu, 04 Apr 2024 01:31:46 +0000
Message-ID: <293063.rc1550751629@nixpkgs.nixlore.dev>
In-Reply-To: <293063.patch.bb145640a099@nixpkgs.nixlore.dev>
References: <293063@nixpkgs.nixlore.dev> <293063.patch.bb145640a099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293063#discussion_r1550751629
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix

And I am also not sure if we what to add more such things to the unwrapped drv in `common.nix`.

It makes iterating on changes more time-consuming, since you literally have to build a full chromium from scratch and only then are able to see if it works.

How about we move this to the mess that calls itself `pkgs/applications/networking/browsers/chromium/default.nix` instead? 🫠

Or maybe I am missing something here.
