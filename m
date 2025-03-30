From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgrest: init module
Date: Sun, 30 Mar 2025 12:24:39 +0000
Message-ID: <394041.c2764535163@nixpkgs.nixlore.dev>
In-Reply-To: <394041@nixpkgs.nixlore.dev>
References: <394041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394041#issuecomment-2764535163
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Agree, it should be opt-in. Otherwise it would be very surprising behavior for NixOS users.

Disabled `db-config` by default.

---

Also tested on aarch64-linux, revised the option docs a bit and added release notes.

Thanks for the feedback everyone!
