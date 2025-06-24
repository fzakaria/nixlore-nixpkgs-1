From: "AkinoKaede" <AkinoKaede@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lima: failed to find lima-guestagent on macOS after 1.1.1
Date: Tue, 24 Jun 2025 16:29:33 +0000
Message-ID: <419596.c3001143020@nixpkgs.nixlore.dev>
In-Reply-To: <419596@nixpkgs.nixlore.dev>
References: <419596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419596#issuecomment-3001143020
X-GitHub-Login: AkinoKaede
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I tired run `/nix/store/hin7fgwrl5rafw1rcrdqis7gnha9ncr2-home-manager-path/bin/limactl start`, then it works.
```bash
ls -l /etc/profiles/per-user/<username>/bin/limactl
lrwxr-xr-x@ 1 root  wheel  73 Jan  1  1970 /etc/profiles/per-user/<username>/bin/limactl -> /nix/store/hin7fgwrl5rafw1rcrdqis7gnha9ncr2-home-manager-path/bin/limactl
```
