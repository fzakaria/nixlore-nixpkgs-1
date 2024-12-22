From: "rodfersou" <rodfersou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whisper-cpp: add ROCm and Vulkan support, rename from openai-whisper-cpp
Date: Sun, 22 Dec 2024 05:33:57 +0000
Message-ID: <365033.c2558338033@nixpkgs.nixlore.dev>
In-Reply-To: <365033@nixpkgs.nixlore.dev>
References: <365033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365033#issuecomment-2558338033
X-GitHub-Login: rodfersou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is what happens when try to run the failed binary
```bash
 ...failed_results/whisper-cpp-aarch64-darwin/bin 
$ ./whisper-cpp
dyld[10672]: Library not loaded: libwhisper.1.dylib
  Referenced from: <3DC12AEA-5D8F-3F2A-8F4F-964BFAD19413> /nix/store/xp339mpr218ppnkm6fcrr9j3c6ckhx09-whisper-cpp-1.7.2/bin/whisper-cpp
  Reason: tried: 'libwhisper.1.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OSlibwhisper.1.dylib' (no such file), 'libwhisper.1.dylib' (no such file), '/usr/local/lib/libwhisper.1.dylib' (no such file), '/usr/lib/libwhisper.1.dylib' (no such file, not in dyld cache), '/nix/store/xp339mpr218ppnkm6fcrr9j3c6ckhx09-whisper-cpp-1.7.2/bin/libwhisper.1.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OS/nix/store/xp339mpr218ppnkm6fcrr9j3c6ckhx09-whisper-cpp-1.7.2/bin/libwhisper.1.dylib' (no such file), '/nix/store/xp339mpr218ppnkm6fcrr9j3c6ckhx09-whisper-cpp-1.7.2/bin/libwhisper.1.dylib' (no such file), '/usr/local/lib/libwhisper.1.dylib' (no such file), '/usr/lib/libwhisper.1.dylib' (no such file, not in dyld cache)
[1]    10672 abort      ./whisper-cpp
```
