From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_testing_bcachefs: remove and use linux_testing instead
Date: Tue, 17 Oct 2023 10:04:56 +0000
Message-ID: <261602.c1766091417@nixpkgs.nixlore.dev>
In-Reply-To: <261602@nixpkgs.nixlore.dev>
References: <261602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261602#issuecomment-1766091417
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For a future note, I should probably alias ``linuxPackages_testing_bcachefs`` and ``linux_testing_bcachefs`` to ``_testing``.
Then, once it's in official releases, have it throw.
