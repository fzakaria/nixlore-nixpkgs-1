From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] homebridge: init at 1.11.0; homebridge-config-ui-x: init at 5.1.0; nixos/homebridge: init
Date: Tue, 22 Jul 2025 09:55:36 +0000
Message-ID: <262427.r3042185062@nixpkgs.nixlore.dev>
In-Reply-To: <262427@nixpkgs.nixlore.dev>
References: <262427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262427#pullrequestreview-3042185062
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
[johnrtitor@build05:~]$ nix build --print-out-paths github:nixos/nixpkgs/refs/pull/262427/merge#nixosTests.homebridge --print-out-paths
/nix/store/hxi25hlxs706a1hkdkpj131pkk6zi2d6-vm-test-run-homebridge
```

builds fine in aarch64-linux.

Reviewed-by: JohnRTitor <JohnRTitor@users.noreply.github.com>
