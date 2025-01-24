From: "voronind-com" <voronind-com@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/ollama rocm broken for RX 6900 XT.
Date: Fri, 24 Jan 2025 06:35:10 +0000
Message-ID: <375910.c2611708022@nixpkgs.nixlore.dev>
In-Reply-To: <375910@nixpkgs.nixlore.dev>
References: <375910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375910#issuecomment-2611708022
X-GitHub-Login: voronind-com
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`rocmOverrideGfx = "10.3.0";` didn't work. Using `ollama-rocm` also did nothing. I think fazo96 is right and I just need to wait for 375745 to get fixed.
