From: "lelgenio" <lelgenio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] npmInstallHook: extract nodejsInstall{Manuals,Executables}
Date: Tue, 27 Aug 2024 00:17:17 +0000
Message-ID: <336644.c2311330418@nixpkgs.nixlore.dev>
In-Reply-To: <336644@nixpkgs.nixlore.dev>
References: <336644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336644#issuecomment-2311330418
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```bash
postInstall+=(nodejsInstallExecutables)
```

Just to be clear, I know something like this could be done, but I avoided it on purpose because this can easily cause problems for users of `buildNpmPackage`. I only made this PR to be able to reuse the installation code.
