From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rockstarlang: init at 2.0.30
Date: Mon, 10 Mar 2025 22:14:26 +0000
Message-ID: <372755.c2711966924@nixpkgs.nixlore.dev>
In-Reply-To: <372755@nixpkgs.nixlore.dev>
References: <372755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372755#issuecomment-2711966924
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would perhaps be good to clean up the output
```
results/rockstarlang-x86_64-linux/
├── bin
│   ├── createdump
│   ├── libclrgcexp.so
│   ├── libclrgc.so
│   ├── libclrjit.so
│   ├── libcoreclr.so
│   ├── libcoreclrtraceptprovider.so
│   ├── libhostfxr.so
│   ├── libhostpolicy.so
│   ├── libmscordaccore.so
│   ├── libmscordbi.so
│   ├── libSystem.Globalization.Native.so
│   ├── libSystem.IO.Compression.Native.so
│   ├── libSystem.Native.so
│   ├── libSystem.Net.Security.Native.so
│   ├── libSystem.Security.Cryptography.Native.OpenSsl.so
│   └── rockstar
```
All those .so files don't really belong in /bin.
