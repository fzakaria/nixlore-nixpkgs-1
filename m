From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: init at 0.129.1
Date: Thu, 04 Apr 2024 09:10:26 +0000
Message-ID: <284010.c2036615965@nixpkgs.nixlore.dev>
In-Reply-To: <284010@nixpkgs.nixlore.dev>
References: <284010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284010#issuecomment-2036615965
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you get the tests to pass on your side?

Tried with Nix on Ubuntu 24.04 now and it builds fine, but crashes on launch due to vulkan driver stuff (with both X11 and Wayland backends). Given that it works fine on NixOS I don't consider this a blocker though (assuming darwin is fine).
