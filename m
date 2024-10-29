From: "MangoIV" <MangoIV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfsUnstable: 2.2.6 -> 2.3.0-rc2
Date: Tue, 29 Oct 2024 14:25:21 +0000
Message-ID: <352111.c2444425375@nixpkgs.nixlore.dev>
In-Reply-To: <352111@nixpkgs.nixlore.dev>
References: <352111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352111#issuecomment-2444425375
X-GitHub-Login: MangoIV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know if this is the correct place to ask ~ but why is it that the EOL kernel versions get "removed" while the kernel versions that use an old ZFS get marked as broken? It seems like weird UI for me to "suggest" a broken kernel to a user instead of staying on an EOL kernel for until the next stable kernel has zfs support again. It would be nice if I could add the old kernel to my allowed insecure packages instead of risking a broken system / having to roll back to an old kernel that caused me issues.
