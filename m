From: "sbourdeauducq" <sbourdeauducq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services.openssh.authorizedKeysInHomedir breaks gitea SSH authentication
Date: Mon, 03 Jun 2024 09:31:05 +0000
Message-ID: <316851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316851
X-GitHub-Login: sbourdeauducq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When ``services.openssh.authorizedKeysInHomedir`` is set to ``false`` on a system that runs gitea, git-over-SSH (gitea@server:org/repos.git) does not work anymore due to failing authentications.

 @Ma27  @techknowlogick  @SuperSandro2000

---
GitHub: https://github.com/NixOS/nixpkgs/issues/316851
