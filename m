From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Why is the default docker version still at 24?
Date: Thu, 18 Jul 2024 22:20:35 +0000
Message-ID: <328275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/328275
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Today one of my containers wouldn't start after I updated the docker-compose file and it was due to the docker engine being too old to support a certain feature.

Easy enough to fix in config but is there a specific reason the `docker` attribute points at `docker_24` rather than `docker_27`?

Last time the attr was touched was https://github.com/NixOS/nixpkgs/commit/2318de70529d5b15293037943e470c1d77c4cb2c

@offlinehacker @vdemeester @periklis @teutat3s @otavio @guoard

---
GitHub: https://github.com/NixOS/nixpkgs/issues/328275
