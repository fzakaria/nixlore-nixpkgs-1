From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Replacing ofBorg with GitHub Actions
Date: Thu, 14 Nov 2024 07:51:52 +0000
Message-ID: <355847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355847
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is one of the two plans to ensure we can also perform github evaluation checks in the future.

See https://discourse.nixos.org/t/infrastructure-announcement-the-future-of-ofborg-your-help-needed/56025
for more information.

To replace OfBorg’s functions with GitHub Actions the following tasks need to be implemented:

- [x] Running evaluation checks on Nixpkgs
- [ ] Eval NixOS options.
- [x] Identifying package rebuilds and adding appropriate labels to the repository.
- [x] Notifying package maintainers
- [ ] (Optional) Rebuilding selected packages for Linux/macOS.
- [x] build lib-tests if ./lib changes
- [x] Performance report equivalent

I already created a proof of concept pull request here: https://github.com/NixOS/nixpkgs/pull/352808

**Update**

We have our first jitsi meeting to coordinate the migration on the 14.11 (today) at 17:00 UTC (18:00 Berlin time) at https://jitsi.lassul.us/nixos-infra

---
GitHub: https://github.com/NixOS/nixpkgs/issues/355847
