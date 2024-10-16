From: "ruby0b" <ruby0b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyload-ng: drop js2py due to CVE-2024-28397
Date: Wed, 16 Oct 2024 01:11:08 +0000
Message-ID: <348917.c2415482948@nixpkgs.nixlore.dev>
In-Reply-To: <348917@nixpkgs.nixlore.dev>
References: <348917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348917#issuecomment-2415482948
X-GitHub-Login: ruby0b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I guess just patching js2py makes more sense, apparently this is all you need: https://github.com/Marven11/CVE-2024-28397-js2py-Sandbox-Escape/blob/main/patch.txt
Kinda unfortunate that js2py is basically abandonware...
