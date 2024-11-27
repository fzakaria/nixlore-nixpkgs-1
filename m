From: "MFlossmann" <MFlossmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alvr: build from source
Date: Wed, 27 Nov 2024 19:09:56 +0000
Message-ID: <308097.c2504611647@nixpkgs.nixlore.dev>
In-Reply-To: <308097@nixpkgs.nixlore.dev>
References: <308097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308097#issuecomment-2504611647
X-GitHub-Login: MFlossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got a new problem with a GTX 1660 TI: 

```
ERROR Encoder: cu->cuMemcpy2DAsync(&cpy, cuda_dev->stream) failed
ERROR Encoder:  -> CUDA_ERROR_INVALID_VALUE: invalid argument
ERROR Encoder: 
ERROR error in encoder thread: Failed to transfer Vulkan image to CUDA frame Generic error in an external library
```

Both Headset and VR view are black, until SteamVR hits a restart loop, with the same error. Not sure what other info to supply, other than me being on the most current unstable state of nixpkgs.
