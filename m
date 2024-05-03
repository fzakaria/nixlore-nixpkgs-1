From: "phsb5321" <phsb5321@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: poetry
Date: Fri, 03 May 2024 21:22:29 +0000
Message-ID: <308213.c2093781075@nixpkgs.nixlore.dev>
In-Reply-To: <308213@nixpkgs.nixlore.dev>
References: <308213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308213#issuecomment-2093781075
X-GitHub-Login: phsb5321
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem persists for me

╰─❯ nix run nixpkgs\#poetry -- --version
error: builder for '/nix/store/mc3vbrgnzrkcxm8ivaxvaylgqdkb3gcf-python3.11-poetry-1.8.2.drv' failed with exit code 1;
       last 10 log lines:
       > Creating a wheel...
       > * Getting build dependencies for wheel...
       > * Building wheel...
       > Successfully built poetry-1.8.2-py3-none-any.whl
       > Finished creating a wheel...
       > Finished executing pypaBuildPhase
       > Running phase: pythonRuntimeDepsCheckHook
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for poetry-1.8.2-py3-none-any.whl
       >   - dulwich<0.22.0,>=0.21.2 not satisfied by version 0.22.1
       For full logs, run 'nix log /nix/store/mc3vbrgnzrkcxm8ivaxvaylgqdkb3gcf-python3.11-poetry-1.8.2.drv'.
