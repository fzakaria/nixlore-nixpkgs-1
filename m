From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nikto: 2.2.0 -> 2.5.0
Date: Sun, 26 Nov 2023 03:21:07 +0000
Message-ID: <269949.c1826477656@nixpkgs.nixlore.dev>
In-Reply-To: <269949@nixpkgs.nixlore.dev>
References: <269949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269949#issuecomment-1826477656
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did a `nixpkgs-review`, it looks all good, how did you trigger the error you're mentioning ? Are you running on NixOS or running Nix under a non NixOS Linux distro?
```
┏━ Dependency Graph with 2 roots:
┃ ✔︎ source 
┃    ┌─ ⏳︎ source
┃ ┌─ ✔︎ nikto-2.5.0 
┃ ✔︎ review-shell 
┣━━━ Builds          
┗━ ∑︎ ⏵︎ 0 │ ✔︎ 3 │ ⏳︎ 1 │ Finished at 03:17:40 after 3s

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/269949

1 package built:
```

I also tested the binary functionality, it did work, thanks for your PR @happysalada 

```
- Nikto v2.5.0
---------------------------------------------------------------------------
+ ERROR: No host (-host) specified
```
