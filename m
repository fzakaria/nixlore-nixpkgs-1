From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcachefs-tools: 1.3.3 -> 1.3.5
Date: Tue, 12 Dec 2023 08:42:18 +0000
Message-ID: <273620.c1851542208@nixpkgs.nixlore.dev>
In-Reply-To: <273620@nixpkgs.nixlore.dev>
References: <273620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273620#issuecomment-1851542208
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On second thought, this PR CAN be somewhat tested using ``bcachefsLinuxTesting``.
Unfortunately the rest of the tests are broken due to the broken old bcachefs kernel.
Honestly, we can merge this as-is as long as we test at least ``bcachefsLinuxTesting``.
