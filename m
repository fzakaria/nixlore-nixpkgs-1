From: "scriptod911" <scriptod911@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freedownloadmanager: init at 6.26.1.6177
Date: Sat, 05 Apr 2025 12:26:45 +0000
Message-ID: <396271.c2780696291@nixpkgs.nixlore.dev>
In-Reply-To: <396271@nixpkgs.nixlore.dev>
References: <396271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396271#issuecomment-2780696291
X-GitHub-Login: scriptod911
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Whats up from it building for virtually everything else other than x86_64 Linux? I reached this check output before but I couldn't really understand.

From what I can see there is the maintainer error for some reason:

```nix
error: undefined variable 'scriptod911'

at /nix/store/rsdiar264d1l1nivijl7y3zx2gvrykni-source/pkgs/by-name/fr/freedownloadmanager/package.nix:97:43:
   96|     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
   97|     maintainers = with lib.maintainers; [ scriptod911 ];
     |                                           ^
   98|     mainProgram = "fdm";
```

But I'm not sure how this is only failing for x86_64 or even why it is failing. I clearly defined myself as a maintainer.
