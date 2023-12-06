From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sunshine nvenc error `Cannot load libcuda.so.1`, defaulting to software encoding
Date: Wed, 06 Dec 2023 21:27:11 +0000
Message-ID: <272221.c1843717228@nixpkgs.nixlore.dev>
In-Reply-To: <272221@nixpkgs.nixlore.dev>
References: <272221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272221#issuecomment-1843717228
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have a (reliable) NVIDIA box anymore, but I think https://github.com/NixOS/nixpkgs/pull/235655 should resolve building with `config.cudaSupport`, it'll just take a rebase.

I would think that `autoAddOpenGLRunpathHook` _could_ expose `libcuda.so.1` if it were added with `config.cudaSupport` -- maybe give that a shot and see if it helps?
