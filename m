From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bcachefs: can't mount multi-device FS by UUID
Date: Thu, 23 Nov 2023 10:50:12 +0000
Message-ID: <269401.c1824206379@nixpkgs.nixlore.dev>
In-Reply-To: <269401@nixpkgs.nixlore.dev>
References: <269401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269401#issuecomment-1824206379
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

actually there seem to be no initrd problems as it correctly only uses the first devices for unlocking, so I'll close this
