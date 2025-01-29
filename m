From: "jadewilk" <jadewilk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] autotier: init at 1.2.0, lib45d: init at 0.3.6, nixos/autotierfs: init module
Date: Wed, 29 Jan 2025 02:00:02 +0000
Message-ID: <335846.c2620470175@nixpkgs.nixlore.dev>
In-Reply-To: <335846@nixpkgs.nixlore.dev>
References: <335846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335846#issuecomment-2620470175
X-GitHub-Login: jadewilk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested after applying changes and it is working locally on one disk on my pc. Late February I am building a new nas so will be able to test it in prod at that point across hard drives+ssds.

This MR is ready for testing now, the pr can be applied to your local nixpkgs via
```
url = "https://github.com/NixOS/nixpkgs/pull/335846.patch";
hash = "sha256-mafTBM6zk4KnyVPtzhAUbeR7B8JRhrGitYk25afwr6U=";
```
