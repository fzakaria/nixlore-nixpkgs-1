From: "Dan-Theriault" <Dan-Theriault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tailscale-nginx-auth service should support caddy and traefik
Date: Wed, 21 Feb 2024 04:47:18 +0000
Message-ID: <290353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290353
X-GitHub-Login: Dan-Theriault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Despite the name, tailscale's nginx-auth application works fine with both caddy and traefik. Unfortunately, the nixos service for it is tightly coupled with nginx. It should be possible to run the auth service without enabling nginx.

### Steps to reproduce

N/A

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/290353
