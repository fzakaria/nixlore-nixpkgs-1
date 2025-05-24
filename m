From: "deng232" <deng232@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: How to setup nginx to redirect from port to port in the same domain name?
Date: Sat, 24 May 2025 05:37:24 +0000
Message-ID: <410409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410409
X-GitHub-Login: deng232
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 I need to set port 80 to redirect to some other port which replace 443 because 443 reserved for the VPN to camouflage. However in the nixos ngnix option. location attribute are shared with every port, I'm not sure how to make 80 return 301 which point to the new https port, and https port return the root content.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/410409
