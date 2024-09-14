From: "BarrOff" <BarrOff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libnss_nis: init at 3.2
Date: Sat, 14 Sep 2024 16:08:47 +0000
Message-ID: <341870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341870
X-GitHub-Login: BarrOff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR adds the *libnss_nis* NSS module package.
It allows [NSS](https://en.wikipedia.org/wiki/Name_Service_Switch) to query [NIS](https://en.wikipedia.org/wiki/Network_Information_Service) for information.
More information is available on the [project's homepage](https://github.com/thkukuk/libnss_nis)

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
- [x] tested the package against a real world NIS system

---
GitHub: https://github.com/NixOS/nixpkgs/pull/341870
base-commit: d2b699551a5206ca6e9a17790e2e022aa957a537
