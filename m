From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustdesk-flutter: 1.3.2 ->1.3.7
Date: Mon, 10 Feb 2025 02:39:56 +0000
Message-ID: <380265.c2646794936@nixpkgs.nixlore.dev>
In-Reply-To: <380265@nixpkgs.nixlore.dev>
References: <380265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380265#issuecomment-2646794936
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
rustdesk-1.3.7-vendor-staging> buildPhase completed in 1 minutes 42 seconds
┏━ Dependency Graph:
┃       ┌─ ✔ rustdesk-1.3.7-vendor-staging ⏱ 2m22s
┃    ┌─ ⏸ rustdesk-1.3.7-vendor
┃ ┌─ ⏸ rustdesk-1.3.7
┃ ⏸ review-shell
┣━━━ Builds
┗━ ∑ ⏵ 0 │ ✔ 1 │ ⏸ 3 │ Finished at 18:37:02 after 2m30s

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/380265

--------- Report for 'aarch64-linux' ---------
3 packages failed to build:
rustdesk-flutter rustdesk-flutter.debug rustdesk-flutter.pubcache

error: build log of '/nix/store/fdd2mgccha8idirqzfwj95n16kpijawg-rustdesk-1.3.7.drv^*' is not available
error: build log of '/nix/store/a0m8hlz2n74wkjklg0si5r435105njna-rustdesk-1.3.7' is not available
error: build log of '/nix/store/fdd2mgccha8idirqzfwj95n16kpijawg-rustdesk-1.3.7.drv^*' is not available
error: build log of '/nix/store/dzinrda1fns8n2g4l2mkvj0fh88czvid-rustdesk-1.3.7-debug' is not available
error: build log of '/nix/store/fdd2mgccha8idirqzfwj95n16kpijawg-rustdesk-1.3.7.drv^*' is not available
error: build log of '/nix/store/ynrz554cj1nbwmvggd7ychh94hi4piaj-rustdesk-1.3.7-pubcache' is not available
Posting result comment on https://github.com/NixOS/nixpkgs/pull/380265
```
