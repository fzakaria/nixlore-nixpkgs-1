From: "YellowOnion" <YellowOnion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bcachefs: can't mount multi-device FS by UUID
Date: Fri, 15 Dec 2023 06:44:23 +0000
Message-ID: <269401.c1857361246@nixpkgs.nixlore.dev>
In-Reply-To: <269401@nixpkgs.nixlore.dev>
References: <269401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269401#issuecomment-1857361246
X-GitHub-Login: YellowOnion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@chayleaf Sorry late reply, Could you report this to util-linux guys? they might need a dump of your superblock to figure out why it can't read it.
