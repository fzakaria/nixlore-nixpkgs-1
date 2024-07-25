From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Enforce nixfmt on new files and changed files that were already formatted
Date: Thu, 25 Jul 2024 06:48:26 +0000
Message-ID: <326407.c2249582246@nixpkgs.nixlore.dev>
In-Reply-To: <326407@nixpkgs.nixlore.dev>
References: <326407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326407#issuecomment-2249582246
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These changes seam to break https://github.com/NixOS/nixpkgs/pull/313671.

![image](https://github.com/user-attachments/assets/101d65e8-bb0e-45fe-9495-856e85b4b88d)

Running the suggested command (see below) resolves in no changes. I tried using `nixfmt` and `nixfmt-rfc-style`.
```
nixfmt 'nixos/modules/services/networking/suricata/default.nix' 'nixos/modules/services/networking/suricata/settings.nix' 'nixos/tests/suricata.nix'
```
Any idea how I could fix this problem?
