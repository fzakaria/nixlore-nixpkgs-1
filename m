From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] persepolis: 3.2.0 -> 4.0.1
Date: Mon, 04 Mar 2024 01:24:08 +0000
Message-ID: <292837.r1913214648@nixpkgs.nixlore.dev>
In-Reply-To: <292837@nixpkgs.nixlore.dev>
References: <292837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292837#pullrequestreview-1913214648
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the crappy github interface does not allow commenting non-diffed lines:

1. Reword description to be not self-referent: 

   `"A GUI for aria2"`

2. licenses should be gpl3Plus
3. Set meta.mainProgram
4. Migrate the package to by-name (optional but nice)
