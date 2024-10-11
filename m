From: "FraGag" <FraGag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] slade, sladeUnstable: Fix and update
Date: Fri, 11 Oct 2024 01:02:44 +0000
Message-ID: <322061.c2406328537@nixpkgs.nixlore.dev>
In-Reply-To: <322061@nixpkgs.nixlore.dev>
References: <322061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322061#issuecomment-2406328537
X-GitHub-Login: FraGag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've rebased the branch on top of the current master (d3429a135af936205b7af11a70780cb03260586c), further updated `sladeUnstable`, and added `wrapGAppsHook3` to `sladeUnstable` (copied from `slade`) to fix crashes.
