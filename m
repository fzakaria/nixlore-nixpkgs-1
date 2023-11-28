From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Allow disabling binary packages via config flag
Date: Tue, 28 Nov 2023 09:24:20 +0000
Message-ID: <270593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270593
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When reviewing core changes using the likes of `nixpkgs-review`, I must wait through the download of a bunch of binary packages that I don't want to have to care about.

We should have an option that makes eval of binary packages error out like unfree or broken packages. Disabled by default of course.

nixpkgs-review could implement that on their own by filtering the paths based on meta attributes but I think a solution in Nixpkgs would be simpler.

cc @risicle

---
GitHub: https://github.com/NixOS/nixpkgs/issues/270593
