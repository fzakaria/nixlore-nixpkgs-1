From: "timoteuszelle" <timoteuszelle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] stack-client: init at 5.3.1
Date: Tue, 11 Feb 2025 20:28:08 +0000
Message-ID: <381270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381270
X-GitHub-Login: timoteuszelle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add Stack client, a WebDAV-based cloud storage client by TransIP. Homepage: https://www.transip.nl/stack/

This PR adds the Stack client, which is a desktop application that allows users to sync and manage their files with TransIP's Stack cloud storage service. The client uses WebDAV protocol for communication with the cloud storage.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`?
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [ ] Added a release notes entry (not needed for new packages)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/381270
base-commit: c467a40d68f6074ebb45a6d2878c65a688eb02fc
