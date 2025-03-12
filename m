From: "lucc" <lucc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs-manual: in document html links broken when reading local
Date: Wed, 12 Mar 2025 20:12:01 +0000
Message-ID: <388528.c2718993491@nixpkgs.nixlore.dev>
In-Reply-To: <388528@nixpkgs.nixlore.dev>
References: <388528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388528#issuecomment-2718993491
X-GitHub-Login: lucc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe it is also possible to fix the links inside the generated html.  They did work some time ago and I just checked and the file was already called `manual.html` at that time.


So I did a bisect and it turns out the problem was introduced in 10a75ab5b2c237e3c30556d65de3ee49ff4b6830
