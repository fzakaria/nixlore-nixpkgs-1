From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libvirtd: easier use of virtiofs
Date: Sat, 06 Jan 2024 15:27:27 +0000
Message-ID: <279179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279179
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To share a folder between the host and guest vm, the `virtiofsd` package has to be installed, and  `<binary path="/run/current-system/sw/bin/virtiofsd"/>` has to be added to every shared filesystem's xml. If the latter is not added, starting the virtual machine will result in an error: Unable to find a satisfying virtiofsd.

There could be an option that installs virtiofsd and makes sure libvirtd can access it.

### Notify maintainers

@fpletz @globin @thiagokokada

---
GitHub: https://github.com/NixOS/nixpkgs/issues/279179
