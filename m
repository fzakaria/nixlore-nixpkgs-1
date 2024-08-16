From: "boustanihani" <boustanihani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: CPU-X has no GUI on NixOS 24.05
Date: Fri, 16 Aug 2024 08:47:01 +0000
Message-ID: <335065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335065
X-GitHub-Login: boustanihani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When trying to start the App from the launcher, nothing happens.

In the terminal `cpu-x` starts the text based version, but typing `cpu-x --gtk` throws the following error =>

`/nix/store/civvgvhph13794gcq735bjm93pw9n43p-cpu-x-5.0.4/bin/.cpu-x-wrapped: unrecognized option '--gtk'`

Source:
https://github.com/NixOS/nixpkgs/blob/nixos-24.05/pkgs/by-name/cp/cpu-x/package.nix

Also check:
https://github.com/TheTumultuousUnicornOfDarkness/CPU-X?tab=readme-ov-file#usage

And this is my system:
![Bildschirmfoto vom 2024-08-16 10-45-15](https://github.com/user-attachments/assets/ceef7796-27d6-4715-93b2-88175d0205d1)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/335065
