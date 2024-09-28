From: "papanito" <papanito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuxedo-keyboard: 3.2.14 -> 4.6.2
Date: Sat, 28 Sep 2024 16:10:32 +0000
Message-ID: <337287.c2380722430@nixpkgs.nixlore.dev>
In-Reply-To: <337287@nixpkgs.nixlore.dev>
References: <337287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337287#issuecomment-2380722430
X-GitHub-Login: papanito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 Mhh ok I can't build due to a conflict :-(

```
error: builder for '/nix/store/dsnl0nqpvkb0h0dplp694yif6y666hc4-linux-6.6.52-modules.drv' failed with exit code 25;
       last 1 log lines:
       > error: collision between `/nix/store/d4a8d8lk1fi3svqk8sfpfy7yigkckrvq-tuxedo-keyboard-6.6.52-3.2.14/lib/modules/6.6.52/clevo_acpi.ko' and `/nix/store/dr43l4pqlfs21hfshxhzfjjwngnwli62-tuxedo-keyboard-6.6.52-4.6.2/lib/modules/6.6.52/clevo_acpi.ko'
       For full logs, run 'nix log /nix/store/dsnl0nqpvkb0h0dplp694yif6y666hc4-linux-6.6.52-modules.drv'.
error: 1 dependencies of derivation '/nix/store/pd1jz4fqkg3b1xxh4pli4r41pvswxr6q-nixos-system-clawfinger-24.05.20240927.f651414.drv' failed to build
```
