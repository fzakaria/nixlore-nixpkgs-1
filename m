From: "hadilq" <hadilq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: androidenv.composeAndroidPackages produces broken emulator on aarch64-darwin
Date: Fri, 29 Nov 2024 03:52:48 +0000
Message-ID: <359918.c2507045135@nixpkgs.nixlore.dev>
In-Reply-To: <359918@nixpkgs.nixlore.dev>
References: <359918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359918#issuecomment-2507045135
X-GitHub-Login: hadilq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't get the question in the first place! It's not reproducible in NixOS or even on my old x86_64 Mac! I got
```
$ result/libexec/android-sdk/emulator/emulator
INFO    | Storing crashdata in: /tmp/android-hadi/emu-crash-35.1.4.db, detection is enabled for process: 137289
INFO    | Android emulator version 35.1.4.0 (build_id 11672324) (CL:N/A)
ERROR   | No AVD specified. Use '@foo' or '-avd foo' to launch a virtual device named 'foo'
```
Also I cannot find any solution for Apple silicon VM on x86_64 Linux host!! So I may come back to this problem in a month if I got my hand on an Apple Silicon one. Meanwhile anyone else who has access to those chips is welcome to contribute. Thanks!
