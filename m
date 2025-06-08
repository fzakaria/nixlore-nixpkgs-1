From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib/testing: fix network module
Date: Sun, 08 Jun 2025 10:42:39 +0000
Message-ID: <414953.c2953908155@nixpkgs.nixlore.dev>
In-Reply-To: <414953@nixpkgs.nixlore.dev>
References: <414953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414953#issuecomment-2953908155
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```

[johnrtitor@build01:~]$ nix build github:nixos/nixpkgs/refs/pull/414953/merge#nixosTests.containers-hosts --print-out-paths
evaluation warning: system.stateVersion is not set, defaulting to 25.11. Read why this matters on https://nixos.org/manual/nixos/stable/options.html#opt-system.stateVersion.
evaluation warning: system.stateVersion is not set, defaulting to 25.11. Read why this matters on https://nixos.org/manual/nixos/stable/options.html#opt-system.stateVersion.
/nix/store/pqhggz01m4x45yjaslzqbiwysicdprdz-vm-test-run-containers-hosts
```

Should be just fine. Merging as this resolves a channel blocker.
