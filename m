From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] liba2i: init at 0.6
Date: Wed, 28 Feb 2024 22:31:36 +0000
Message-ID: <282329.r1907565158@nixpkgs.nixlore.dev>
In-Reply-To: <282329@nixpkgs.nixlore.dev>
References: <282329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282329#pullrequestreview-1907565158
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The output has a link lib/liba2i.so -> liba2i.so.0 but the library is at lib/liba2i.so.0.6 so the link is broken.
