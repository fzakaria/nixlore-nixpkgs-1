From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam: 1.5.3 -> 1.6.0
Date: Sun, 21 Jan 2024 00:00:02 +0000
Message-ID: <282136.c1902447367@nixpkgs.nixlore.dev>
In-Reply-To: <282136@nixpkgs.nixlore.dev>
References: <282136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282136#issuecomment-1902447367
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The one CVE listed (CVE-2024-22365) doesn't directly apply to any nixos modules so I'm not sure if this deserves a security label and a backport (or more likely cherry pick of the one patch to 23.11). I don't think this has any backwards incompatible changes. Gonna build and test first.
