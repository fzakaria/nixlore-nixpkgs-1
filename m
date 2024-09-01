From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] singularity: 4.1.4 -> 4.1.5
Date: Sun, 01 Sep 2024 11:20:56 +0000
Message-ID: <334789.r2274341555@nixpkgs.nixlore.dev>
In-Reply-To: <334789@nixpkgs.nixlore.dev>
References: <334789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334789#pullrequestreview-2274341555
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Not sure what the warning is about
```
singularity-image-hello-cowsay.sif> WARNING: Unable to get key server client configuration: error making request to server: Get "https://cloud.sylabs.io/assets/config/config.prod.json": dial tcp: lookup cloud.sylabs.io on [::1]:53: read udp [::1]:57137->[::1]:53: read: connection refused
```
but both image building and running works on NixOS (x86_64-linux)
```
perl: warning: Setting locale failed.
perl: warning: Please check that your locale settings:
	LANGUAGE = (unset),
	LC_ALL = (unset),
	LANG = "en_US.UTF-8"
    are supported and installed on your system.
perl: warning: Falling back to the standard locale ("C").
INFO:    Mounting image with FUSE.
WARNING: passwd file doesn't exist in container, not updating
WARNING: group file doesn't exist in container, not updating
 _______________
< Hello, world! >
 ---------------
        \   ^__^
         \  (oo)\_______
            (__)\       )\/\
                ||----w |
                ||     ||
```
LGTM!

Reviewed-by: ShamrockLee <ShamrockLee@users.noreply.github.com>
