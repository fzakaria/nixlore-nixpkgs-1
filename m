From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fwupd: 2.0.9 -> 2.0.12
Date: Sun, 08 Jun 2025 08:38:25 +0000
Message-ID: <409742.r2908270633@nixpkgs.nixlore.dev>
In-Reply-To: <409742@nixpkgs.nixlore.dev>
References: <409742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409742#pullrequestreview-2908270633
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I skipped the tests (`doCheck = false`) and used this combined with https://github.com/NixOS/nixpkgs/pull/414593 and https://github.com/NixOS/nixpkgs/pull/407777, which allowed me to upgrade/downgrade my firmware. This wasn't possible with the previous version: https://github.com/fwupd/firmware-hp/issues/4

Reviewed-by: bobvanderlinden <bobvanderlinden@users.noreply.github.com>
