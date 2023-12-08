From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mission-center: 0.3.3 -> 0.4.1
Date: Fri, 08 Dec 2023 13:12:09 +0000
Message-ID: <272899.c1847146172@nixpkgs.nixlore.dev>
In-Reply-To: <272899@nixpkgs.nixlore.dev>
References: <272899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272899#issuecomment-1847146172
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As I said in #268732 you need to patch another file.

Oh I had completely forgot about this.
I saw that [lapce has `gl_loader` as will in its dependencies](https://github.com/NixOS/nixpkgs/blob/b482c6ff1bac463adbac30d952b2aef72f074a25/pkgs/applications/editors/lapce/Cargo.lock#L1823-L1831) but doesn't seem to include any patch. But maybe the situation is not the same there.

The file that you mentioned is outside of the `mission-center` repo right ?
