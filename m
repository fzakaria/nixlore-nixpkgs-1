From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rcp: 0.15.0 -> 0.16.0
Date: Tue, 14 Jan 2025 04:12:52 +0000
Message-ID: <373556.c2588907935@nixpkgs.nixlore.dev>
In-Reply-To: <373556@nixpkgs.nixlore.dev>
References: <373556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373556#issuecomment-2588907935
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Caused by:
       >   process didn't exit successfully: `/private/tmp/nix-build-rcp-0.16.0.drv-0/source/target/release/build/procfs-0456e4c948c80bd2/build-script-build` (exit status: 1)
       >   --- stderr
       >   Building procfs on an for a unsupported platform. Currently only linux and android are supported
       >   (Your current target_os is macos)
       > warning: build failed, waiting for other jobs to finish...
       For full logs, run 'nix log /nix/store/9y9aiv18l4rlw56frj0hilbq11dss4i6-rcp-0.16.0.drv'.
```
