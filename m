From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: google-chrome: fails to initialise vulkan implementation due to missing libvulkan.so.1
Date: Thu, 03 Oct 2024 16:37:10 +0000
Message-ID: <346197.c2391855473@nixpkgs.nixlore.dev>
In-Reply-To: <346197@nixpkgs.nixlore.dev>
References: <346197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346197#issuecomment-2391855473
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We do [copy all the needed files](https://github.com/NixOS/nixpkgs/blob/27e30d177e57d912d614c88c622dcfdb2e6e6515/pkgs/by-name/go/google-chrome/package.nix#L213-L214) from the deb package.

And `libvulkan.so.1` exists in `$out/share/google/chrome/`.
