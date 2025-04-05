From: "wlcx" <wlcx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openterface-qt: 0.2.0 -> 0.3.1, generate language files via lrelease
Date: Sat, 05 Apr 2025 16:23:22 +0000
Message-ID: <396022.r2744934636@nixpkgs.nixlore.dev>
In-Reply-To: <396022@nixpkgs.nixlore.dev>
References: <396022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396022#pullrequestreview-2744934636
X-GitHub-Login: wlcx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hm, doesn't seem to build for me, looks like we need to generate language files now (`lrelease openterfaceQT.pro`), `lrelease` is in kdePackages.qttools.

Also, looks like 0.3.1 was released in the meantime :)
