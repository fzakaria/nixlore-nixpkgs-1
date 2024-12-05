From: "Zuruuh" <Zuruuh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bun: 1.1.34 -> 1.1.38
Date: Thu, 05 Dec 2024 08:13:11 +0000
Message-ID: <360759.c2519535253@nixpkgs.nixlore.dev>
In-Reply-To: <360759@nixpkgs.nixlore.dev>
References: <360759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360759#issuecomment-2519535253
X-GitHub-Login: Zuruuh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Small heads up, this does not build on `aarch64-darwin` as the zip archive contains two folders (additionnal `__MACOSX`) :+1:
![image](https://github.com/user-attachments/assets/dc2b2e31-2e29-4883-9022-81c102077d62)

```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/k024xd7rws8yk9sj92p0zhcyp9k6g270-bun-darwin-aarch64.zip
unpacker produced multiple directories
```
