From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ida-free: https://web.archive.org/ is unreachable
Date: Fri, 11 Oct 2024 14:20:37 +0000
Message-ID: <347919.c2407519935@nixpkgs.nixlore.dev>
In-Reply-To: <347919@nixpkgs.nixlore.dev>
References: <347919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347919#issuecomment-2407519935
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What was the reason to use the web archive as a mirror btw ?

It's a precautionary measure so that if Hex-Rays decides to remove the download, the package is still buildable.

You can download the file via `https://out7.hex-rays.com/files/idafree84_linux.run`. Just replace the URL in the `package.nix` with that and it should build again. But I don't think this is something we want upstreamed now, since the web archive should (hopefully) be back up soon.
