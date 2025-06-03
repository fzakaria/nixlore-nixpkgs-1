From: "6543" <6543@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: add option enabledApps
Date: Tue, 03 Jun 2025 21:37:51 +0000
Message-ID: <413422.c2937278233@nixpkgs.nixlore.dev>
In-Reply-To: <413422@nixpkgs.nixlore.dev>
References: <413422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413422#issuecomment-2937278233
X-GitHub-Login: 6543
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

example log:
```
Jun 04 00:02:11 NEXTCLOUD nextcloud-setup-start[37248]: No upgrade required.
Jun 04 00:02:11 NEXTCLOUD nextcloud-setup-start[37248]: Note: This command triggers the upgrade actions associated with a new version. The new version's updated source files must be deployed in advance.
Jun 04 00:02:11 NEXTCLOUD nextcloud-setup-start[37248]: See the upgrade documentation: https://docs.nextcloud.com/server/31/go.php?to=admin-update for more information.
Jun 04 00:02:12 NEXTCLOUD nextcloud-setup-start[37342]: System config value trusted_domains deleted
Jun 04 00:02:15 NEXTCLOUD nextcloud-setup-start[37376]: suspicious_login 9.0.1 enabled
Jun 04 00:02:19 NEXTCLOUD nextcloud-setup-start[37459]: user_ldap 1.22.0 enabled
Jun 04 00:02:20 NEXTCLOUD nextcloud-setup-start[37498]: encryption 2.19.0 disabled
Jun 04 00:02:21 NEXTCLOUD nextcloud-setup-start[37512]: files_external 1.23.0 disabled
Jun 04 00:02:22 NEXTCLOUD nextcloud-setup-start[37593]: System config value trusted_domains => 0 set to string cloud.example.com
Jun 04 00:02:23 NEXTCLOUD nextcloud-setup-start[37596]: System config value trusted_domains => 1 set to string nextcloud.local
Jun 04 00:02:23 NEXTCLOUD systemd[1]: nextcloud-setup.service: Deactivated successfully.
Jun 04 00:02:23 NEXTCLOUD systemd[1]: Finished nextcloud-setup.service.
```
