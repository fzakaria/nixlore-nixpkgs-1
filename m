From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] csharp-ls: 0.15.0 -> 0.16.0; mark as broken on `aarch64-darwin`
Date: Tue, 24 Dec 2024 15:36:06 +0000
Message-ID: <367940.c2561238615@nixpkgs.nixlore.dev>
In-Reply-To: <367940@nixpkgs.nixlore.dev>
References: <367940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367940#issuecomment-2561238615
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Crashes for some reason only on `aarch64-darwin`:
```
fish: Job 2, './result/bin/csharp-ls' terminated by signal SIGKILL (Forced quit)
```
