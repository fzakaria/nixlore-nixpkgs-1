From: "wolcen" <wolcen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: envision: Cannot build any profile outside of WiVRn
Date: Wed, 02 Apr 2025 02:52:37 +0000
Message-ID: <378252.c2771213513@nixpkgs.nixlore.dev>
In-Reply-To: <378252@nixpkgs.nixlore.dev>
References: <378252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378252#issuecomment-2771213513
X-GitHub-Login: wolcen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New to Nix/NixOS still, but just a quick comment that I'm seeing this too.

I believe the error below is just how CMake expresses what was already described above by snrubthinks (🤷 ?), but hopefully it's still useful:

```
CMake Error: The following variables are used in this project, but they are set to NOTFOUND.
Please set them or make sure they are set and tested correctly in the CMake files:
lz4_LIBRARIES
    linked by target "rosbag" in directory /home/xxxx/.local/share/envision/basalt/thirdparty/ros

-- Generating done (0.1s)
CMake Generate step failed.  Build files cannot be regenerated correctly.
```

On unstable / nix is 2.24.13 ... don't really understand building things myself as yet, but may try with recommendations in #358664
