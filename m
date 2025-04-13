From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ivpn-ui: init at 3.14.29
Date: Sun, 13 Apr 2025 20:19:44 +0000
Message-ID: <388384.c2800107827@nixpkgs.nixlore.dev>
In-Reply-To: <388384@nixpkgs.nixlore.dev>
References: <388384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388384#issuecomment-2800107827
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should services.ivpn.enable = true; add the desktop app to the environment like with other VPNs? (See Unable to install the official IVPN Desktop app #337129 also)

How does that interact with headless systems? I would say no for now.

---

Migration of packages can be done separately but yeah, eventually we want to have migrated most things
