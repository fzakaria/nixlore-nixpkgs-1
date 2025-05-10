From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] k3s_1_33: init 1.33.0+k3s1
Date: Sat, 10 May 2025 14:20:03 +0000
Message-ID: <405902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405902
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

k3s_1_33: init 1.33.0+k3s1

https://github.com/k3s-io/k3s/releases/tag/v1.33.0%2Bk3s1

- I have not updated latest K3s to use this version since we have not tested this broadly. I'm basically making this package available at this point in time such that we can test it and guarantee it is working as expected. Before changing the default k3s to this version.

CC @NixOS/k3s

---
GitHub: https://github.com/NixOS/nixpkgs/pull/405902
base-commit: 0bb671aaa84205c180ec9122d9aa2f5823b7b2aa
