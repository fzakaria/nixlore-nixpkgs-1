From: "RAVENz46" <RAVENz46@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot fetch patch for bzip2
Date: Tue, 21 May 2024 05:08:59 +0000
Message-ID: <313301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313301
X-GitHub-Login: RAVENz46
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I tried some DNS but still got error.
```console
$ nix log /nix/store/1kvr4k6xs8v1h2x6vclfwkjg64zrlfxn-bzip2-1.0.6.2-autoconfiscated.patch.drv
warning: The interpretation of store paths arguments ending in `.drv` recently changed. If this command is now failing try again with '/nix/store/1kvr4k6xs8v1h2x6vclfwkjg64zrlfxn-bzip2-1.0.6.2-autoconfiscated.patch.drv^*'
@nix {"action":"start","fields":["https://ftp.suse.com/pub/people/sbrabec/bzip2/for_downstream/bzip2-1.0.6.2-autoconfiscated.patch"],"id":4294976486,"level":4,"parent":0,"text":"downloading 'https://ftp.suse.com/>
@nix {"action":"result","fields":[0,0,0,0],"id":4294976486,"type":105}
@nix {"action":"result","fields":[0,0,0,0],"id":4294976486,"type":105}
@nix {"action":"result","fields":[0,0,0,0],"id":4294976486,"type":105}
@nix {"action":"result","fields":[0,0,0,0],"id":4294976486,"type":105}
@nix {"action":"result","fields":[0,0,0,0],"id":4294976486,"type":105}
@nix {"action":"result","fields":[0,0,0,0],"id":4294976486,"type":105}
@nix {"action":"result","fields":[0,0,0,0],"id":4294976486,"type":105}
@nix {"action":"result","fields":[0,0,0,0],"id":4294976486,"type":105}
@nix {"action":"result","fields":[0,0,0,0],"id":4294976486,"type":105}
@nix {"action":"result","fields":[0,0,0,0],"id":4294976486,"type":105}
@nix {"action":"result","fields":[0,0,0,0],"id":4294976486,"type":105}
@nix {"action":"result","fields":[0,0,0,0],"id":4294976486,"type":105}
@nix {"action":"result","fields":[0,0,0,0],"id":4294976486,"type":105}
@nix {"action":"result","fields":[0,0,0,0],"id":4294976486,"type":105}
@nix {"action":"result","fields":[0,0,0,0],"id":4294976486,"type":105}
@nix {"action":"result","fields":[0,0,0,0],"id":4294976486,"type":105}
@nix {"action":"result","fields":[0,0,0,0],"id":4294976486,"type":105}
@nix {"action":"result","fields":[0,0,0,0],"id":4294976486,"type":105}
@nix {"action":"result","fields":[0,0,0,0],"id":4294976486,"type":105}
@nix {"action":"result","fields":[0,0,0,0],"id":4294976486,"type":105}
@nix {"action":"result","fields":[0,0,0,0],"id":4294976486,"type":105}
@nix {"action":"result","fields":[0,0,0,0],"id":4294976486,"type":105}
@nix {"action":"result","fields":[0,0,0,0],"id":4294976486,"type":105}
@nix {"action":"result","fields":[0,0,0,0],"id":4294976486,"type":105}
@nix {"action":"result","fields":[0,0,0,0],"id":4294976486,"type":105}
@nix {"action":"result","fields":[0,0,0,0],"id":4294976486,"type":105}
@nix {"action":"result","fields":[0,0,0,0],"id":4294976486,"type":105}
@nix {"action":"result","fields":[0,0,0,0],"id":4294976486,"type":105}
@nix {"action":"result","fields":[0,0,0,0],"id":4294976486,"type":105}
@nix {"action":"result","fields":[0,0,0,0],"id":4294976486,"type":105}
@nix {"action":"result","fields":[0,0,0,0],"id":4294976486,"type":105}
@nix {"action":"result","fields":[0,0,0,0],"id":4294976486,"type":105}
@nix {"action":"result","fields":[0,0,0,0],"id":4294976486,"type":105}
@nix {"action":"result","fields":[0,0,0,0],"id":4294976486,"type":105}
@nix {"action":"result","fields":[0,0,0,0],"id":4294976486,"type":105}
@nix {"action":"result","fields":[0,0,0,0],"id":4294976486,"type":105}
@nix {"action":"result","fields":[0,0,0,0],"id":4294976486,"type":105}
@nix {"action":"result","fields":[0,0,0,0],"id":4294976486,"type":105}
@nix {"action":"result","fields":[0,0,0,0],"id":4294976486,"type":105}
@nix {"action":"result","fields":[0,0,0,0],"id":4294976486,"type":105}
@nix {"action":"result","fields":[0,0,0,0],"id":4294976486,"type":105}
@nix {"action":"result","fields":[0,0,0,0],"id":4294976486,"type":105}
@nix {"action":"result","fields":[0,0,0,0],"id":4294976486,"type":105}
@nix {"action":"result","fields":[0,0,0,0],"id":4294976486,"type":105}
@nix {"action":"result","fields":[0,0,0,0],"id":4294976486,"type":105}
@nix {"action":"result","fields":[0,0,0,0],"id":4294976486,"type":105}
@nix {"action":"result","fields":[0,0,0,0],"id":4294976486,"type":105}
@nix {"action":"result","fields":[0,0,0,0],"id":4294976486,"type":105}
@nix {"action":"result","fields":[0,0,0,0],"id":4294976486,"type":105}
@nix {"action":"result","fields":[0,0,0,0],"id":4294976486,"type":105}
@nix {"action":"result","fields":[0,0,0,0],"id":4294976486,"type":105}
@nix {"action":"result","fields":[0,0,0,0],"id":4294976486,"type":105}
@nix {"action":"result","fields":[0,0,0,0],"id":4294976486,"type":105}
...skipping...
@nix {"action":"result","fields":[0,0,0,0],"id":4294976486,"type":105}
@nix {"action":"result","fields":[0,0,0,0],"id":4294976486,"type":105}
@nix {"action":"result","fields":[0,0,0,0],"id":4294976486,"type":105}
@nix {"action":"result","fields":[0,0,0,0],"id":4294976486,"type":105}
@nix {"action":"result","fields":[0,0,0,0],"id":4294976486,"type":105}
@nix {"action":"result","fields":[0,0,0,0],"id":4294976486,"type":105}
@nix {"action":"result","fields":[0,0,0,0],"id":4294976486,"type":105}
@nix {"action":"result","fields":[0,0,0,0],"id":4294976486,"type":105}
@nix {"action":"result","fields":[0,0,0,0],"id":4294976486,"type":105}
@nix {"action":"result","fields":[0,0,0,0],"id":4294976486,"type":105}
@nix {"action":"result","fields":[0,0,0,0],"id":4294976486,"type":105}
@nix {"action":"result","fields":[0,0,0,0],"id":4294976486,"type":105}
@nix {"action":"result","fields":[0,0,0,0],"id":4294976486,"type":105}
@nix {"action":"result","fields":[0,0,0,0],"id":4294976486,"type":105}
@nix {"action":"result","fields":[0,0,0,0],"id":4294976486,"type":105}
@nix {"action":"result","fields":[0,0,0,0],"id":4294976486,"type":105}
@nix {"action":"result","fields":[0,0,0,0],"id":4294976486,"type":105}
@nix {"action":"result","fields":[0,0,0,0],"id":4294976486,"type":105}
@nix {"action":"result","fields":[0,0,0,0],"id":4294976486,"type":105}
@nix {"action":"result","fields":[0,0,0,0],"id":4294976486,"type":105}
@nix {"action":"result","fields":[0,0,0,0],"id":4294976486,"type":105}
@nix {"action":"result","fields":[0,0,0,0],"id":4294976486,"type":105}
@nix {"action":"result","fields":[0,0,0,0],"id":4294976486,"type":105}
@nix {"action":"result","fields":[0,0,0,0],"id":4294976486,"type":105}
@nix {"action":"result","fields":[0,0,0,0],"id":4294976486,"type":105}
@nix {"action":"result","fields":[0,0,0,0],"id":4294976486,"type":105}
@nix {"action":"result","fields":[0,0,0,0],"id":4294976486,"type":105}
@nix {"action":"result","fields":[0,0,0,0],"id":4294976486,"type":105}
@nix {"action":"result","fields":[0,0,0,0],"id":4294976486,"type":105}
@nix {"action":"result","fields":[0,0,0,0],"id":4294976486,"type":105}
@nix {"action":"result","fields":[0,0,0,0],"id":4294976486,"type":105}
@nix {"action":"result","fields":[0,0,0,0],"id":4294976486,"type":105}
@nix {"action":"result","fields":[0,0,0,0],"id":4294976486,"type":105}
@nix {"action":"result","fields":[0,0,0,0],"id":4294976486,"type":105}
@nix {"action":"result","fields":[0,0,0,0],"id":4294976486,"type":105}
@nix {"action":"result","fields":[0,0,0,0],"id":4294976486,"type":105}
@nix {"action":"result","fields":[0,0,0,0],"id":4294976486,"type":105}
@nix {"action":"result","fields":[0,0,0,0],"id":4294976486,"type":105}
@nix {"action":"result","fields":[0,0,0,0],"id":4294976486,"type":105}
@nix {"action":"result","fields":[0,0,0,0],"id":4294976486,"type":105}
@nix {"action":"result","fields":[0,0,0,0],"id":4294976486,"type":105}
@nix {"action":"result","fields":[0,0,0,0],"id":4294976486,"type":105}
@nix {"action":"result","fields":[0,0,0,0],"id":4294976486,"type":105}
@nix {"action":"result","fields":[0,0,0,0],"id":4294976486,"type":105}
@nix {"action":"result","fields":[0,0,0,0],"id":4294976486,"type":105}
@nix {"action":"result","fields":[0,0,0,0],"id":4294976486,"type":105}
@nix {"action":"result","fields":[0,0,0,0],"id":4294976486,"type":105}
@nix {"action":"result","fields":[0,0,0,0],"id":4294976486,"type":105}
@nix {"action":"result","fields":[0,0,0,0],"id":4294976486,"type":105}
@nix {"action":"stop","id":4294976486}
error:
       … writing file '/nix/store/ws73d521m0im6x7nhb0836i51z2yd9dq-bzip2-1.0.6.2-autoconfiscated.patch'

       error: unable to download 'https://ftp.suse.com/pub/people/sbrabec/bzip2/for_downstream/bzip2-1.0.6.2-autoconfiscated.patch': Timeout was reached (28)
```


### Steps to reproduce



## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.1, NixOS, 24.05 (Uakari), 24.05.20240517.4a6b83b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/0aavdx9m5ms1cj5pb1dx0brbrbigy8ij-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/313301
