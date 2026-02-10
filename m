From: "fidgetingbits" <fidgetingbits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/systemd-automounts: might cause orphaned mount units -> inhibiting switch generations
Date: Tue, 10 Feb 2026 08:49:42 +0000
Message-ID: <398523.c3876224381@nixpkgs.nixlore.dev>
In-Reply-To: <398523@nixpkgs.nixlore.dev>
References: <398523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398523#issuecomment-3876224381
X-GitHub-Login: fidgetingbits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried to rebuild with the sshfs entry disabled (commented out) that had triggered what I just wrote in my [previous comment](https://github.com/NixOS/nixpkgs/issues/398523#issuecomment-3876172995), and now I finally hit the other error I had originally run into on my other box:

```
restarting systemd...
reloading user units for aa...
restarting sysinit-reactivation.target
Error: Failed to get unit mnt-moth\x2dbackups.mount

Caused by:
    Unit mnt-moth\x2dbackups.mount not loaded.
Error:
   0: Activation (test) failed
   1: Activating configuration (exit status Exited(1))
```
