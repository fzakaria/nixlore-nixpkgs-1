From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hickory-dns: 0.25.0-alpha.5 -> 0.25.1
Date: Tue, 25 Mar 2025 15:49:39 +0000
Message-ID: <393065.r2714301474@nixpkgs.nixlore.dev>
In-Reply-To: <393065@nixpkgs.nixlore.dev>
References: <393065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393065#pullrequestreview-2714301474
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
passthru.updateScript = nix-update-script {
    # remove when 0.25.0 is released
    extraArgs = [
      "--version"
      "unstable"
    ];
  };
  ```
  
  should we switch back to stable updater now?
