From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apptainer: 1.3.0 -> 1.3.1
Date: Wed, 24 Apr 2024 23:32:37 +0000
Message-ID: <306626.r2021127655@nixpkgs.nixlore.dev>
In-Reply-To: <306626@nixpkgs.nixlore.dev>
References: <306626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306626#pullrequestreview-2021127655
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
$ nix run .#apptainer -- exec "$(nix build --no-link --print-out-paths .#apptainer.tests.image-hello-cowsay)" hello | nix run .#apptainer -- exec "$(nix build --no-link --print-out-paths .#apptainer.tests.image-hello-cowsay)" cowsay
INFO:    gocryptfs not found, will not be able to use gocryptfs
INFO:    gocryptfs not found, will not be able to use gocryptfs
WARNING: passwd file doesn't exist in container, not updating
WARNING: group file doesn't exist in container, not updating
WARNING: passwd file doesn't exist in container, not updating
WARNING: group file doesn't exist in container, not updating
perl: warning: Setting locale failed.
perl: warning: Please check that your locale settings:
        LANGUAGE = "",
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
