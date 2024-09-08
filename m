From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apptainer: 1.3.3 -> 1.3.4
Date: Sun, 08 Sep 2024 19:53:38 +0000
Message-ID: <339718.r2288594643@nixpkgs.nixlore.dev>
In-Reply-To: <339718@nixpkgs.nixlore.dev>
References: <339718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339718#pullrequestreview-2288594643
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM!
```
❯ singularity exec /nix/store/72cjlby9akcbnw6fnnkm218ygn552pqn-apptainer-image-hello-cowsay.sif hello | singularity exec /nix/store/72cjlby9akcbnw6fnnkm218ygn552pqn-apptainer-image-hello-cowsay.sif cowsay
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
