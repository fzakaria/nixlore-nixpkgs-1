From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libserdes: 7.6.1 -> 7.5.5
Date: Thu, 11 Jul 2024 11:00:12 +0000
Message-ID: <326033.c2222634287@nixpkgs.nixlore.dev>
In-Reply-To: <326033@nixpkgs.nixlore.dev>
References: <326033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326033#issuecomment-2222634287
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Somehow managed to miss that the minor version went down. I think the reason is that 7.5.5 is the [latest release in the repo](https://github.com/confluentinc/libserdes/tags). There’s no change to the hash in the diff as there are no real changes between releases.

Anyway, closing this since there’s no need to just change the version.
