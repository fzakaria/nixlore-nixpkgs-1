From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: heimdal
Date: Thu, 10 Oct 2024 14:59:39 +0000
Message-ID: <347616.c2405370515@nixpkgs.nixlore.dev>
In-Reply-To: <347616@nixpkgs.nixlore.dev>
References: <347616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347616#issuecomment-2405370515
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like x86 linux passthru test even failed. 

> ./check-iprop: line 43: /bin/pwd: not found

Darwin tests seems to not be supported by the `make-test-pyton.nix` used to generate the `kerberos_server-heimdal` tests 

>error: a 'aarch64-linux' with features {} is required to build '/nix/store/zq8l2mlwkkxzgcgz6g20azy0qa7igvq9-10-heimdal.conf.drv', but I am a 'aarch64-darwin' with features {benchmark, big-parallel, nixos-test} 
>error: a 'x86_64-linux' with features {} is required to build '/nix/store/apfag2zyidha87zcvk4z1kjba7zaww5b-append-initrd-secrets.drv', but I am a 'x86_64-darwin' with features {benchmark, big-parallel, nixos-test}

![image](https://github.com/user-attachments/assets/25052ed2-808b-45c0-8849-056f9a3c3264)
lol
