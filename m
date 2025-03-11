From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podman-desktop: 1.16.2 -> 1.17.1
Date: Tue, 11 Mar 2025 01:09:08 +0000
Message-ID: <388848.c2712196944@nixpkgs.nixlore.dev>
In-Reply-To: <388848@nixpkgs.nixlore.dev>
References: <388848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388848#issuecomment-2712196944
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is something about signing attempt in Electron. The message right after your last successful message for me (in my successful build) is

```
skipped macOS application code signing  reason=cannot find valid "Developer ID Application" identity or custom non-Apple code signing certificate, it could cause some undefined behaviour, e.g. macOS localized description not visible, see https://electron.build/code-signing allIdentities=
```

(and then it also lists some signing identities registered on this machine)
