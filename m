From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [release-25.05] signal-desktop.webrtc: use gn_2233 to unbreak
Date: Sun, 22 Jun 2025 21:17:26 +0000
Message-ID: <419048.c2994456320@nixpkgs.nixlore.dev>
In-Reply-To: <419048@nixpkgs.nixlore.dev>
References: <419048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419048#issuecomment-2994456320
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```bash
# git log --oneline -n 3
7bcd08c98796 (HEAD) Merge 899cd214d943ee7fc18a0f4278da06307964bb81 into c7ab75210cb8cb16ddd8f290755d9558edde7ee1
899cd214d943 signal-desktop.webrtc: use gn_2233 to unbreak
a4a1a0c1348c gn_2233: init

# nix-build -A signal-desktop.tests --system x86_64-linux
/nix/store/kbvwdjxb9rg2vb1dyghbjzp47vpd4l39-vm-test-run-signal-desktop

# nix-build -A signal-desktop.tests --system aarch64-linux
/nix/store/gmj57jykg7bxp1n2w8ydd0f4wg06gn6m-vm-test-run-signal-desktop
```
