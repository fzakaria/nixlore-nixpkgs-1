From: "HaidYi" <HaidYi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] change kube-scheduler and kube-controller-manager default port to 10259 and 10257
Date: Mon, 10 Feb 2025 04:04:39 +0000
Message-ID: <380811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380811
X-GitHub-Login: HaidYi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

Change the default port of kube-scheduler and kube-controller-manager to `10259` and `10257`, as `kubernetes >= 1.22` uses these two ports by default. If not changing them, the default option will make the health probe fail.

- Built on platform(s)

  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin

---
GitHub: https://github.com/NixOS/nixpkgs/pull/380811
base-commit: f202c36babad2412fc20a061d56c1f378efa806d
