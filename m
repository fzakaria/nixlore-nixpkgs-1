From: "mabl" <mabl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sweethome3d.*: opengl issue
Date: Wed, 21 May 2025 16:59:03 +0000
Message-ID: <303646.c2898635813@nixpkgs.nixlore.dev>
In-Reply-To: <303646@nixpkgs.nixlore.dev>
References: <303646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303646#issuecomment-2898635813
X-GitHub-Login: mabl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For everyone that has issues with black flickering on sweethome3d (wayland, Nvidia 575.51.02). I could get it to work reliably by setting sun.java2d.d3d=false in the startup script.
