From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zed-editor vulkan errors on non-nixos distros
Date: Tue, 08 Dec 2026 08:59:32 +0000
Message-ID: <337761.c7511659324@nixpkgs.nixlore.dev>
In-Reply-To: <337761@nixpkgs.nixlore.dev>
References: <337761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337761#issuecomment-7511659324
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a general problem of GPU-driven applications in nixpkgs (hence why outside projects like nixGL exist), not something we should address in the zed-editor package. I think we should close this as "not planned".
