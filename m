From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ufetch: init at 0.3
Date: Mon, 11 Dec 2023 20:21:25 +0000
Message-ID: <266274.c1850827604@nixpkgs.nixlore.dev>
In-Reply-To: <266274@nixpkgs.nixlore.dev>
References: <266274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266274#issuecomment-1850827604
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried this package out and it seems to run for quite a while. Afterwards this is the output:

```
[nix-shell:~/.cache/nixpkgs-review/pr-266274]$ time ./results/ufetch/bin/ufetch 
./results/ufetch/bin/ufetch: line 12: /nix/store/zx8aqgdy735qzk81glfwil6mbi6ddqb1-coreutils-9.4/bin/ls: Argument list too long

    \\   \\ //    user@nixos-asus
   ==\\___\\/ //  OS:        24.05.20231201.91050ea (Uakari)
     //    \\//   KERNEL:    Linux 6.6.3
  ==//      //==  UPTIME:    4 days 23:21
   //\\____//     PACKAGES:  0
  // /\\   \\==   SHELL:     bash
    // \\   \\    DE:        KDE

real    0m2.972s
user    0m1.299s
sys     0m1.309s
```

(Seems like there's some caching since the first run was a lot slower than subsequent runs)
