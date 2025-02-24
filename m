From: "aqxa1" <aqxa1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kvmfr: No longer compiles with kernel 6.13 due to MODULE_IMPORT_NS change
Date: Mon, 24 Feb 2025 00:23:25 +0000
Message-ID: <379503.c2677212346@nixpkgs.nixlore.dev>
In-Reply-To: <379503@nixpkgs.nixlore.dev>
References: <379503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379503#issuecomment-2677212346
X-GitHub-Login: aqxa1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll add that the patch does break on 6.12 and earlier, according to my own testing, and further discussion here: https://github.com/gnif/LookingGlass/pull/1149#issuecomment-2677041748

So a check will need to be added for the patch.
