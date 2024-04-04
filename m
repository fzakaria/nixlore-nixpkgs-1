From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chromium: fix ANGLE vulkan backend on NixOS
Date: Thu, 04 Apr 2024 06:15:41 +0000
Message-ID: <293063.rc1550987838@nixpkgs.nixlore.dev>
In-Reply-To: <293063.rc1550751629@nixpkgs.nixlore.dev>
References: <293063@nixpkgs.nixlore.dev> <293063.rc1550751629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293063#discussion_r1550987838
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix

https://github.com/NixOS/nixpkgs/issues/272912#issuecomment-1847877119

Here I got an ltrace for electron, but this behavior should be identical for chromium.
