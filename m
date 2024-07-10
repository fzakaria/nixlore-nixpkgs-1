From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onlyoffice: typo fixes, remove top level `with lib;`
Date: Wed, 10 Jul 2024 09:30:55 +0000
Message-ID: <326047.r2168558889@nixpkgs.nixlore.dev>
In-Reply-To: <326047@nixpkgs.nixlore.dev>
References: <326047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326047#pullrequestreview-2168558889
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Built NixOS manual and checked.
```bash
nix build github:NixOS/nixpkgs/refs/pull/326047/merge#htmlDocs.nixosManual.x86_64-linux --print-build-logs --print-out-paths;
```

Reviewed-by: JohnRTitor <JohnRTitor@users.noreply.github.com>
