From: "gesperon" <gesperon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: OfBorg stuck in: Subscribing to
Date: Fri, 21 Feb 2025 13:24:40 +0000
Message-ID: <383934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383934
X-GitHub-Login: gesperon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have https://github.com/NixOS/nixpkgs/pull/383657 open and the OfBorg checks:

- [google-cloud-sdk, google-cloud-sdk.passthru.tests on aarch64-linux](https://github.com/NixOS/nixpkgs/pull/383657/checks?check_run_id=37542290146)
- [google-cloud-sdk, google-cloud-sdk.passthru.tests on x86_64-linux](https://github.com/NixOS/nixpkgs/pull/383657/checks?check_run_id=37542289215)

 have been stuck for almost 24h in:

```
→ logger starting
→ fetching existing attempts for nixos/nixpkgs.383657
Socket created...
→ fetching log for 6454c402-6e17-44e6-a8ed-e06d241b5cf7
→ fetching log for 9ec9fa8c-a454-4246-9256-71f7044b1098
Connected...
Subscribing to "nixos/nixpkgs.383657"...
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/383934
