From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add tests for grpc related python packages
Date: Fri, 25 Oct 2024 10:10:15 +0000
Message-ID: <351132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351132
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

grpc and related python packages should always have compatible versions, otherwise things could break. For now there are only comments regarding this but no tests that  verifies compatibility. Ideally, the tests would be added to the individual python packages and also to grpc so that they are run if either package changes.

The following python packages need tests to verify compatibility with grpc:

- [ ] pythonPackages.grpcio
- [ ] pythonPackages.grpcio-channelz
- [ ] pythonPackages.grpcio-health-checking
- [ ] pythonPackages.grpcio-reflection
- [ ] pythonPackages.grpcio-status
- [ ] pythonPackages.grpcio-status
- [ ] pythonPackages.grpcio-testing
- [ ] pythonPackages.grpcio-tools

---
GitHub: https://github.com/NixOS/nixpkgs/issues/351132
