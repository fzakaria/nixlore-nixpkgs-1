From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] Contrib/0/rfc169 proof/out
Date: Fri, 26 Jan 2024 21:24:18 +0000
Message-ID: <284107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284107
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Supporting code for proposed [RFC0169](https://github.com/NixOS/rfcs/pull/169)

```
nix-repl> cmus.override { alsaSupport = false; }
trace: warning: Feature parameter 'alsaSupport' is deprecated in favor of 'with_alsa'.
«derivation /nix/store/jm87wmcnpibrxfzwz95i51zh2qdxxp32-cmus-2.10.0.drv»

nix-repl> cmus.override { with_alsa = false; }
«derivation /nix/store/jm87wmcnpibrxfzwz95i51zh2qdxxp32-cmus-2.10.0.drv»
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/284107
base-commit: d9de6dd272bde241a1f2b97a351380462a4b9da5
