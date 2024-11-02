From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bundler: revert 4dd40b15d8
Date: Sat, 02 Nov 2024 07:09:44 +0000
Message-ID: <353045.c2452902042@nixpkgs.nixlore.dev>
In-Reply-To: <353045@nixpkgs.nixlore.dev>
References: <353045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353045#issuecomment-2452902042
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OfBorg is slow, so: rebuild estimates are pretty small:
```
    284 x86_64-darwin
    578 x86_64-linux
```

and most importantly, `nixosTests.gitlab` got fixed for me (aarch64.nixos.community machine).
