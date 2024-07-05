From: "ADKaster" <ADKaster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ladybird: add GPU support
Date: Fri, 05 Jul 2024 20:45:19 +0000
Message-ID: <322203.c2211394593@nixpkgs.nixlore.dev>
In-Reply-To: <322203@nixpkgs.nixlore.dev>
References: <322203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322203#issuecomment-2211394593
X-GitHub-Login: ADKaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that the ENABLE_ACCELERATED_GRAPHICS flag (which uses OpenGL) is planned to be deprecated for using Skia to access the GPU. Ideally with a Vulkan dep on Linux and Metal dep on macOS.
