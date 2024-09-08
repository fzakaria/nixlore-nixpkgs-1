From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] singularity: 4.1.5 -> 4.2.0
Date: Sun, 08 Sep 2024 19:08:29 +0000
Message-ID: <339717.r2288589261@nixpkgs.nixlore.dev>
In-Reply-To: <339717@nixpkgs.nixlore.dev>
References: <339717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339717#pullrequestreview-2288589261
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM!
```
❯ singularity exec /nix/store/h1km4kidrgsaijcd5yig2aligj2y9w78-singularity-image-hello-cowsay.sif hello | singularity exec /nix/store/h1km4kidrgsaijcd5yig2aligj2y9w78-singularity-image-hello-cowsay.sif exec cowsay
INFO:    Mounting image with FUSE.
INFO:    Mounting image with FUSE.
WARNING: passwd file doesn't exist in container, not updating
WARNING: group file doesn't exist in container, not updating
WARNING: passwd file doesn't exist in container, not updating
WARNING: group file doesn't exist in container, not updating
FATAL:   "exec": executable file not found in $PATH
FATAL:   While reading from post start socket: EOF

nixpkgs_losslesscut on  HEAD (edf1fac) [$] 
❯ singularity exec /nix/store/h1km4kidrgsaijcd5yig2aligj2y9w78-singularity-image-hello-cowsay.sif hello | singularity exec /nix/store/h1km4kidrgsaijcd5yig2aligj2y9w78-singularity-image-hello-cowsay.sif cowsay
INFO:    Mounting image with FUSE.
INFO:    Mounting image with FUSE.
WARNING: passwd file doesn't exist in container, not updating
WARNING: group file doesn't exist in container, not updating
WARNING: passwd file doesn't exist in container, not updating
WARNING: group file doesn't exist in container, not updating
perl: warning: Setting locale failed.
perl: warning: Please check that your locale settings:
	LANGUAGE = (unset),
	LC_ALL = (unset),
	LANG = "en_US.UTF-8"
    are supported and installed on your system.
perl: warning: Falling back to the standard locale ("C").
 _______________
< Hello, world! >
 ---------------
        \   ^__^
         \  (oo)\_______
            (__)\       )\/\
                ||----w |
                ||     ||
```

Reviewed-by: ShamrockLee <ShamrockLee@users.noreply.github.com>
