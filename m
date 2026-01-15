From: "Feyorsh" <Feyorsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wine-discord-ipc-bridge: add support for darwin hosts
Date: Thu, 15 Jan 2026 16:20:02 +0000
Message-ID: <393891.c3755669238@nixpkgs.nixlore.dev>
In-Reply-To: <393891@nixpkgs.nixlore.dev>
References: <393891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393891#issuecomment-3755669238
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works fine on x86_64-darwin, although when I run it on `x86_64-linux` with wine64 I get
```
wine: failed to load L"\\??\\C:\\windows\\syswow64\\ntdll.dll" error c0000135
```
This appears to be an artifact of not creating a Wine directory properly, but it could be an issue with the package itself—would appreciate it if you could test on your machine @uku3lig
