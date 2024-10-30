From: "danilevy1212" <danilevy1212@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sunshine won't work with Cuda
Date: Wed, 30 Oct 2024 01:21:27 +0000
Message-ID: <305891.c2445621244@nixpkgs.nixlore.dev>
In-Reply-To: <305891@nixpkgs.nixlore.dev>
References: <305891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305891#issuecomment-2445621244
X-GitHub-Login: danilevy1212
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello everyone, I am on the latest unstable and this is 100% still happening, CUDA is not found so sunshine throws this warning: `Warning: Attempting to use NVENC without CUDA support. Reverting back to GPU -> RAM -> GPU`

This massively slows down encoding on the host. I installed the flatpak and I can confirm this does NOT occur in the flatpak, I get high FPS when streaming from the flatpak. The way sunshine is being packaged is wrong in nixpkgs, the binary does not get dynamically linked to CUDA, that much I could confirm, but I'm no expert so I don't know if that is expected or not.
