From: "dko1905" <dko1905@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc-xtensa-lx106-embedded-8: init
Date: Wed, 05 Feb 2025 16:57:41 +0000
Message-ID: <375185.c2637501120@nixpkgs.nixlore.dev>
In-Reply-To: <375185@nixpkgs.nixlore.dev>
References: <375185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375185#issuecomment-2637501120
X-GitHub-Login: dko1905
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still experience the error when compiling:
```
/nix/store/sqqhzzqqbyalak00m19jifynw3n7qrgf-xtensa-lx106-none-elf-binutils-2.43.1/bin/xtensa-lx106-none-elf-ld: /home/daniel/dev/dko1905/small-projects/esp8266-rs-01/target/xtensa-esp8266-none-elf/debug/deps/esp8266_rs_01-61465ebd327546af.itoa-edd7093977d51273.itoa.b20fe43254bd76b-cgu.0.rcgu.o.rcgu.o:
compiled for a little endian system and target is big endian
```
