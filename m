From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] unicorn-angr: init at 2.0.1.post1, python313Packages.unicorn-angr: init at 2.0.1.post1
Date: Sun, 09 Mar 2025 00:26:25 +0000
Message-ID: <388155.c2708583850@nixpkgs.nixlore.dev>
In-Reply-To: <388155@nixpkgs.nixlore.dev>
References: <388155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388155#issuecomment-2708583850
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[nix-shell:~/angr-test]$ python keygenme.py 
WARNING  | 2025-03-09 01:22:32,814 | angr.exploration_techniques.explorer | Using unicorn with find/avoid conditions that are a lambda (not a number, set, tuple or list)
WARNING  | 2025-03-09 01:22:32,814 | angr.exploration_techniques.explorer | Unicorn may step over states that match the condition (find or avoid) without stopping.
WARNING  | 2025-03-09 01:22:32,878 | angr.storage.memory_mixins.default_filler_mixin | The program is accessing memory with an unspecified value. This could indicate unwanted behavior.
WARNING  | 2025-03-09 01:22:32,878 | angr.storage.memory_mixins.default_filler_mixin | angr will cope with this by generating an unconstrained symbolic variable and continuing. You can resolve this by:
WARNING  | 2025-03-09 01:22:32,878 | angr.storage.memory_mixins.default_filler_mixin | 1) setting a value to the initial state
WARNING  | 2025-03-09 01:22:32,878 | angr.storage.memory_mixins.default_filler_mixin | 2) adding the state option ZERO_FILL_UNCONSTRAINED_{MEMORY,REGISTERS}, to make unknown regions hold null
WARNING  | 2025-03-09 01:22:32,878 | angr.storage.memory_mixins.default_filler_mixin | 3) adding the state option SYMBOL_FILL_UNCONSTRAINED_{MEMORY,REGISTERS}, to suppress these messages.
WARNING  | 2025-03-09 01:22:32,878 | angr.storage.memory_mixins.default_filler_mixin | Filling memory at 0x7fff0000 with 76 unconstrained bytes referenced from 0x500010 (strlen+0x0 in extern-address space (0x10))
We found at least 103930336094014804597256773575451361601 keys! The Recording Industry Association of Space Penguins says their entire galaxy is now bankrupt, so we might as well have 100 of their keys:
b'jJYI-HP-64X-a2A4'
b'iJYI-HP-78x-a2A4'
[...]
```
