From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_lib/licenses:_mark_`watcom`_as_non=E2=80=90Free?=
Date: Fri, 01 Nov 2024 14:53:11 +0000
Message-ID: <352608.c2452008850@nixpkgs.nixlore.dev>
In-Reply-To: <352608@nixpkgs.nixlore.dev>
References: <352608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352608#issuecomment-2452008850
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`7zz` should be fine now; I just disabled the x86‐only assembly, which probably makes it slower, but is less hassle than replacing it in every downstream package. (How come there’s both that and `p7zip`?)
