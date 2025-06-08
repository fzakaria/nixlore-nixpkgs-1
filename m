From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib/testing: fix network module
Date: Sun, 08 Jun 2025 08:55:04 +0000
Message-ID: <414953.r2908280983@nixpkgs.nixlore.dev>
In-Reply-To: <414953@nixpkgs.nixlore.dev>
References: <414953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414953#pullrequestreview-2908280983
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```

[johnrtitor@build01:~]$ nix build github:nixos/nixpkgs/refs/pull/414953/merge#nixosTests.acme.http01-builtin --print-out-paths
/nix/store/y01y7nn5z05jjv9w17q2v753svh0w9z6-vm-test-run-http01-builtin
```
