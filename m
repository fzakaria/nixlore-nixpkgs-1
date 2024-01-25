From: "aaronmondal" <aaronmondal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia-container-toolkit: 1.9.0 -> 1.15.0-rc.3
Date: Thu, 25 Jan 2024 05:45:32 +0000
Message-ID: <278969.c1909396339@nixpkgs.nixlore.dev>
In-Reply-To: <278969@nixpkgs.nixlore.dev>
References: <278969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278969#issuecomment-1909396339
X-GitHub-Login: aaronmondal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jmbaur I've pulled in your `version`-related linker flags from https://github.com/NixOS/nixpkgs/pull/280184/files. I didn't add the patch though. Should we add it for this bump or is it fine to defer those changes to a presumed `1.15.0-rc.2` update?

- Cross-ref: https://github.com/NixOS/nixpkgs/pull/278607
- Cross-ref: https://github.com/NVIDIA/nvidia-container-toolkit/issues/304
