From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] amazon-qldb-shell: drop
Date: Sun, 25 May 2025 00:24:30 +0000
Message-ID: <410413.c2907522104@nixpkgs.nixlore.dev>
In-Reply-To: <410413@nixpkgs.nixlore.dev>
References: <410413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410413#issuecomment-2907522104
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I did not drop the supporting packages python3Packages.amazon-ion and python3Packages.jsonconversion as they are not directly related and still receives active development. Should we drop them as well as they are just libraries and don't support any packages currently?

IMO as long as they are properly maintained by upstream, we can keep them around.
Though I don't have a very strong opinion about this.
