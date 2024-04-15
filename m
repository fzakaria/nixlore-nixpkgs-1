From: "mrmagic223325" <mrmagic223325@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to compile Ada code with Alire and GPRbuild
Date: Mon, 15 Apr 2024 16:26:04 +0000
Message-ID: <303886.c2057261998@nixpkgs.nixlore.dev>
In-Reply-To: <303886@nixpkgs.nixlore.dev>
References: <303886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303886#issuecomment-2057261998
X-GitHub-Login: mrmagic223325
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What compilers are shown by gprconfig?

```
--------------------------------------------------
gprconfig has found the following compilers on your PATH.
Only those matching the target and the selected compilers are displayed.
   1. GCC-ASM for Asm in /nix/store/s9h0d3wi03wz5ripp6j3627mgsp5h22d-user-environment/bin/ version 12.3.0
   2. GCC-ASM for Asm in /nix/store/v9jzdvzm880qa7fcd6glgh1vhmczfpwy-system-path/bin/ version 12.3.0
   3. GCC-ASM for Asm in /nix/store/kvlhk0gpm2iz1asbw1xjac2ch0r8kyw9-gcc-wrapper-13.2.0/bin/ version 13.2.0
   4. GCC-ASM for Asm2 in /nix/store/s9h0d3wi03wz5ripp6j3627mgsp5h22d-user-environment/bin/ version 12.3.0
   5. GCC-ASM for Asm2 in /nix/store/v9jzdvzm880qa7fcd6glgh1vhmczfpwy-system-path/bin/ version 12.3.0
   6. GCC-ASM for Asm2 in /nix/store/kvlhk0gpm2iz1asbw1xjac2ch0r8kyw9-gcc-wrapper-13.2.0/bin/ version 13.2.0
   7. GCC-ASM for Asm_Cpp in /nix/store/s9h0d3wi03wz5ripp6j3627mgsp5h22d-user-environment/bin/ version 12.3.0
   8. GCC-ASM for Asm_Cpp in /nix/store/v9jzdvzm880qa7fcd6glgh1vhmczfpwy-system-path/bin/ version 12.3.0
   9. GCC-ASM for Asm_Cpp in /nix/store/kvlhk0gpm2iz1asbw1xjac2ch0r8kyw9-gcc-wrapper-13.2.0/bin/ version 13.2.0
  10. LD for Bin_Img in /nix/store/s9h0d3wi03wz5ripp6j3627mgsp5h22d-user-environment/bin/ version 2.41
  11. LD for Bin_Img in /nix/store/v9jzdvzm880qa7fcd6glgh1vhmczfpwy-system-path/bin/ version 2.41
  12. LD for Bin_Img in /nix/store/5ac6jr3asky426rc5qaxrf3wkhzpw1cm-binutils-wrapper-2.41/bin/ version 2.41
  13. LD for Bin_Img in /nix/store/kvlhk0gpm2iz1asbw1xjac2ch0r8kyw9-gcc-wrapper-13.2.0/bin/ version 2.41
  14. GCC for C in /nix/store/s9h0d3wi03wz5ripp6j3627mgsp5h22d-user-environment/bin/ version 12.3.0
  15. GCC for C in /nix/store/v9jzdvzm880qa7fcd6glgh1vhmczfpwy-system-path/bin/ version 12.3.0
  16. GCC for C in /nix/store/kvlhk0gpm2iz1asbw1xjac2ch0r8kyw9-gcc-wrapper-13.2.0/bin/ version 13.2.0
  17. G++ for C++ in /nix/store/s9h0d3wi03wz5ripp6j3627mgsp5h22d-user-environment/bin/ version 12.3.0
  18. G++ for C++ in /nix/store/v9jzdvzm880qa7fcd6glgh1vhmczfpwy-system-path/bin/ version 12.3.0
  19. G++ for C++ in /nix/store/kvlhk0gpm2iz1asbw1xjac2ch0r8kyw9-gcc-wrapper-13.2.0/bin/ version 13.2.0
```

I've tried with both a combination of different ones and all at once but the results seemed to be the same.
