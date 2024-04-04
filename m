From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chromium: fix ANGLE vulkan backend on NixOS
Date: Thu, 04 Apr 2024 20:36:51 +0000
Message-ID: <293063.rc1552397621@nixpkgs.nixlore.dev>
In-Reply-To: <293063.rc1550724015@nixpkgs.nixlore.dev>
References: <293063@nixpkgs.nixlore.dev> <293063.rc1550724015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293063#discussion_r1552397621
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/electron/binary/generic.nix b/pkgs/development/tools/electron/binary/generic.nix

should I move these changes to a follow-up PR, since it is essentially duplicating the chromium changes to the binary releases of electron?
