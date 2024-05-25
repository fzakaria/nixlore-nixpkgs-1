From: "CHN-beta" <CHN-beta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomacs: fix build with CUDA support
Date: Sat, 25 May 2024 03:05:45 +0000
Message-ID: <314186.c2130707294@nixpkgs.nixlore.dev>
In-Reply-To: <314186@nixpkgs.nixlore.dev>
References: <314186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314186#issuecomment-2130707294
X-GitHub-Login: CHN-beta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SomeoneSerge I confirmed the fix `(lib.getOutput "cxxdev" opencv4)` works. I have force pushed the change.
