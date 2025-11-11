From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: add extraSecrets option
Date: Tue, 11 Nov 2025 11:35:51 +0000
Message-ID: <394136.r3447624391@nixpkgs.nixlore.dev>
In-Reply-To: <394136@nixpkgs.nixlore.dev>
References: <394136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394136#pullrequestreview-3447624391
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Could you please add a test for this? You could just add some secret and read it back via `nextcloud-occ config:system:get <key>`
