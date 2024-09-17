From: "MFlossmann" <MFlossmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alvr: build from source
Date: Tue, 17 Sep 2024 23:05:34 +0000
Message-ID: <308097.c2357104020@nixpkgs.nixlore.dev>
In-Reply-To: <308097@nixpkgs.nixlore.dev>
References: <308097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308097#issuecomment-2357104020
X-GitHub-Login: MFlossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if this is the correct place to post it, but I get these errors (after a bunch of `find: '/proc/xxx/fd/yyy': Permission denied` occurences)

```
steam-runtime-identify-library-abi: Failed to execute child process ?/sbin/ldconfig? (No such file or directory)
run.sh[147214]: steam-runtime-identify-library-abi --ldconfig-paths failed, falling back to ldconfig
run.sh[147214]: Warning: An unexpected error occurred while executing "/sbin/ldconfig -XNv", the exit status was 127
```

Also, there are Error dialogues:

- `Encoder:`
- `Encoder: -> CUDA_ERROR_INVALID_VALUE: invalid argument
- `An error has occurred.`
- `error in encoder thread: Failed to transfer Vulkan image to CUDA frame Generic error in an external library`

Also, the Headset stays black, but the Head-tracking and controller tracking works (the 2D-preview window shows head movement and the Controllers). I already tried to set the launch option as described in the ALVR troubleshooting wiki page.

I'm using an Nvidia card (RTX 1660) and a Meta Quest 2. Did anyone else manage to get it to run on an Nvidia GPU?
