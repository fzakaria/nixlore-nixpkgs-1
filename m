From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nodejs: fix flaky test
Date: Fri, 22 Nov 2024 18:36:07 +0000
Message-ID: <358227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358227
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See:
- https://github.com/nodejs/node/pull/47316
- https://github.com/nodejs/node/issues/47200
- upstream fix https://github.com/nodejs/node/pull/55959

## Things done

- Built on platform(s)
  - [x] x86_64-linux
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/358227
base-commit: 48e92e6898c9f0cca79cb9f4837475e4e47a848c
