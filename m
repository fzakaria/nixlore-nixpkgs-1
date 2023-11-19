From: "felixsanz" <felixsanz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vulkan-validation-layers-1.3.268.0
Date: Sun, 19 Nov 2023 16:41:18 +0000
Message-ID: <268429.c1817908919@nixpkgs.nixlore.dev>
In-Reply-To: <268429@nixpkgs.nixlore.dev>
References: <268429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268429#issuecomment-1817908919
X-GitHub-Login: felixsanz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The dependency causing this is vulkan-utility-libraries: 1.3.269 -> 1.3.270

This version bump causes vulkan-validation-layers to fail.

https://github.com/NixOS/nixpkgs/blob/d08965eda2fa4107af04f9839d460a3fd1372d90/pkgs/development/libraries/vulkan-utility-libraries/default.nix

Its only dependency is `vulkan-headers` and that is fine. So problem is `vulkan-utility-libraries 1.3.270`
