From: "ananthb" <ananthb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.miraie-ac: init at 1.1.1
Date: Sat, 05 Jul 2025 11:06:30 +0000
Message-ID: <422479.c3038777307@nixpkgs.nixlore.dev>
In-Reply-To: <422479@nixpkgs.nixlore.dev>
References: <422479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422479#issuecomment-3038777307
X-GitHub-Login: ananthb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's building a wheel but now failing at:

```shell
      ...
       > Successfully built miraie_ac-1.1.1-py3-none-any.whl
       > Finished creating a wheel...
       > Finished executing pypaBuildPhase
       > Running phase: pythonRuntimeDepsCheckHook
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for miraie_ac-1.1.1-py3-none-any.whl
       >   - asyncio not installed
       For full logs, run:
         nix log /nix/store/9a2awksv37nk0pq5ivxcgwq93szfhncl-python3.13-miraie_ac-1.1.1.drv
```
