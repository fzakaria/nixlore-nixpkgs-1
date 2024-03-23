From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CDI: Add `mount-nvidia-binaries` and `mount-nvidia-docker-1-directories` options
Date: Sat, 23 Mar 2024 21:29:22 +0000
Message-ID: <290979.c2016607627@nixpkgs.nixlore.dev>
In-Reply-To: <290979@nixpkgs.nixlore.dev>
References: <290979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290979#issuecomment-2016607627
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SomeoneSerge Please have a look when you can. I removed the `static` and `dynamic` distinction. I think it's also not worth it for the NixOS user in the end.

It's now `hardware.nvidia-container-toolkit` only. I added a generic `mounts` attribute that is populated automatically if `mount-nvidia-executables` or `mount-nvidia-docker-1-directories` are true.

Please, let me know if something is not idiomatic or if it could be improved. Thanks :)
