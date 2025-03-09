From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] copilot-language-server: refactor to use GitHub release
Date: Sun, 09 Mar 2025 23:13:03 +0000
Message-ID: <388201.c2709121705@nixpkgs.nixlore.dev>
In-Reply-To: <388201@nixpkgs.nixlore.dev>
References: <388201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388201#issuecomment-2709121705
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails on `aarch64-linux` with:
```
Running phase: installPhase
install: cannot stat 'linux-arm64/copilot-language-server': No such file or directory
```

Are you sure it is available for this platform?
