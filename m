From: "a-kenji" <a-kenji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] COSMIC Theme Bundles
Date: Fri, 11 Dec 2026 15:00:12 +0000
Message-ID: <600449.c7624506616@nixpkgs.nixlore.dev>
In-Reply-To: <600449@nixpkgs.nixlore.dev>
References: <600449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600449#issuecomment-7624506616
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211150012.oyy7G-DqvrdooAx9bSBN42UT1M2TSLfzYpUn14kwmeI@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 600449 --additional-package nixosTests.cosmic-noxwayland --additional-package nixosTests.cosmic --additional-package nixosTests.cosmic-autologin`
Commit: `6ce8b8c3ebf697e53016432b9f8e0723c08ba1ca`

---
### `x86_64-linux`

  ⏩ 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  ❌ 2 packages failed to build:

- nixosTests.cosmic
- nixosTests.cosmic-noxwayland

  ✅ 1 test built:

- nixosTests.cosmic-autologin

  ✅ 2 packages built:

- cosmic-bg
- cosmic-theme-bundles

Edit: Known Flakyness in the polkit tests.

---

nixosTests.cosmic
<pre>14:58:59Z [ERROR] [L:199] The polkit authentication test failed
14:58:59Z [INFO] [L:213] ================================================================================
14:58:59Z [INFO] [L:214] Performing test to launch GUI applications
14:58:59Z [INFO] [L:242] Running: [&#x27;cosmic-edit&#x27;]
14:59:02Z [INFO] [L:279] The GUI application test for &#x27;cosmic-edit&#x27; (com.system76.CosmicEdit) passed
14:59:02Z [INFO] [L:242] Running: [&#x27;cosmic-files&#x27;]
14:59:05Z [INFO] [L:279] The GUI application test for &#x27;cosmic-files&#x27; (com.system76.CosmicFiles) passed
14:59:05Z [INFO] [L:242] Running: [&#x27;cosmic-player&#x27;]
14:59:08Z [INFO] [L:279] The GUI application test for &#x27;cosmic-player&#x27; (com.system76.CosmicPlayer) passed
14:59:08Z [INFO] [L:242] Running: [&#x27;cosmic-reader&#x27;, &#x27;/nix/store/hg2qwqk0hab65xdcx4b6lkr4ifj7l6i1-empty-pdf&#x27;]
14:59:10Z [INFO] [L:279] The GUI application test for &#x27;cosmic-reader&#x27; (com.system76.CosmicReader) passed
14:59:10Z [INFO] [L:242] Running: [&#x27;cosmic-settings&#x27;]
14:59:16Z [INFO] [L:279] The GUI application test for &#x27;cosmic-settings&#x27; (com.system76.CosmicSettings) passed
14:59:16Z [INFO] [L:242] Running: [&#x27;cosmic-store&#x27;]
14:59:20Z [INFO] [L:279] The GUI application test for &#x27;cosmic-store&#x27; (com.system76.CosmicStore) passed
14:59:20Z [INFO] [L:242] Running: [&#x27;cosmic-term&#x27;]
14:59:23Z [INFO] [L:279] The GUI application test for &#x27;cosmic-term&#x27; (com.system76.CosmicTerm) passed

[119.36s] cleanup
[119.36s] (finished: cleanup, in 0.00 seconds)</pre>

nixosTests.cosmic-noxwayland
<pre>14:59:00Z [ERROR] [L:199] The polkit authentication test failed
14:59:00Z [INFO] [L:213] ================================================================================
14:59:00Z [INFO] [L:214] Performing test to launch GUI applications
14:59:00Z [INFO] [L:242] Running: [&#x27;cosmic-edit&#x27;]
14:59:03Z [INFO] [L:279] The GUI application test for &#x27;cosmic-edit&#x27; (com.system76.CosmicEdit) passed
14:59:03Z [INFO] [L:242] Running: [&#x27;cosmic-files&#x27;]
14:59:06Z [INFO] [L:279] The GUI application test for &#x27;cosmic-files&#x27; (com.system76.CosmicFiles) passed
14:59:06Z [INFO] [L:242] Running: [&#x27;cosmic-player&#x27;]
14:59:09Z [INFO] [L:279] The GUI application test for &#x27;cosmic-player&#x27; (com.system76.CosmicPlayer) passed
14:59:09Z [INFO] [L:242] Running: [&#x27;cosmic-reader&#x27;, &#x27;/nix/store/hg2qwqk0hab65xdcx4b6lkr4ifj7l6i1-empty-pdf&#x27;]
14:59:11Z [INFO] [L:279] The GUI application test for &#x27;cosmic-reader&#x27; (com.system76.CosmicReader) passed
14:59:11Z [INFO] [L:242] Running: [&#x27;cosmic-settings&#x27;]
14:59:18Z [INFO] [L:279] The GUI application test for &#x27;cosmic-settings&#x27; (com.system76.CosmicSettings) passed
14:59:18Z [INFO] [L:242] Running: [&#x27;cosmic-store&#x27;]
14:59:21Z [INFO] [L:279] The GUI application test for &#x27;cosmic-store&#x27; (com.system76.CosmicStore) passed
14:59:21Z [INFO] [L:242] Running: [&#x27;cosmic-term&#x27;]
14:59:24Z [INFO] [L:279] The GUI application test for &#x27;cosmic-term&#x27; (com.system76.CosmicTerm) passed

[118.27s] cleanup
[118.27s] (finished: cleanup, in 0.00 seconds)</pre>
