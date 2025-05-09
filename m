From: "Mikilio" <Mikilio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rocmPackages, ollama: lib.optional never actually evaluates to true
Date: Fri, 09 May 2025 00:01:18 +0000
Message-ID: <405415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405415
X-GitHub-Login: Mikilio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blame/8fcc71459655f2486b3da197b8d6a62f595a33d2/pkgs/by-name/ol/ollama/package.nix#L140

That expression never actually evaluates to true, even if localGpuTargets is set.

@LunNova

---
GitHub: https://github.com/NixOS/nixpkgs/issues/405415
