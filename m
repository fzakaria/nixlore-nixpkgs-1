From: "xzfc" <xzfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add Intel VTune
Date: Sun, 04 Aug 2024 18:14:13 +0000
Message-ID: <307132.c2267625878@nixpkgs.nixlore.dev>
In-Reply-To: <307132@nixpkgs.nixlore.dev>
References: <307132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307132#issuecomment-2267625878
X-GitHub-Login: xzfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update:
- Fix to make it work for `linuxPackages_zen` (by replacing `kernel.version` with `kernel.modDirVersion`).
- Misc cleanups.

---

@lf-
> Maybe the vtune-sepdk package should be called intel-oneapi-vtune-sepdk or idk. It's confusing that it's not at least prefixed intel.

Renamed to `intel-vtune-sepdk`.

For reference, the RPM produced by the upstream build script is named `vtune-sepdk` (grep for `--define "NAME` in the `build-driver` script), but I can't find this package in Intel's yum/apt repos.
