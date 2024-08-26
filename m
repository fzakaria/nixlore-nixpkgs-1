From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/doc/rl-2411: frigate breaking changes
Date: Mon, 26 Aug 2024 04:08:36 +0000
Message-ID: <337388.patch.b51e706d6e34@nixpkgs.nixlore.dev>
In-Reply-To: <337388@nixpkgs.nixlore.dev>
References: <337388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337388/commits/b51e706d6e34b2895011cdf0f96ee8d5de7fbacc
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2411.section.md | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
index c061b0ab6489..6f7d7c049b33 100644
--- a/nixos/doc/manual/release-notes/rl-2411.section.md
+++ b/nixos/doc/manual/release-notes/rl-2411.section.md
@@ -201,6 +201,10 @@
 
 - `pkgs.nextcloud27` has been removed since it's EOL.
 
+- `frigate` was updated past 0.14.0. This release includes various breaking changes, so please go read the [release notes](https://github.com/blakeblackshear/frigate/releases/tag/v0.14.0).
+   Most prominently access to the webinterface and API are now protected by authentication. Retrieve the auto-created
+   admin account from the `frigate.service` journal after upgrading.
+
 - `services.forgejo.mailerPasswordFile` has been deprecated by the drop-in replacement `services.forgejo.secrets.mailer.PASSWD`,
   which is part of the new free-form `services.forgejo.secrets` option.
   `services.forgejo.secrets` is a small wrapper over systemd's `LoadCredential=`. It has the same structure (sections/keys) as
