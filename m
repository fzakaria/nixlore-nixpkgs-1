From: "kai-tub" <kai-tub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefly-iii & firefly-iii-data-importer NixOS Module fail to start
Date: Mon, 16 Sep 2024 20:40:16 +0000
Message-ID: <342285.c2353988357@nixpkgs.nixlore.dev>
In-Reply-To: <342285@nixpkgs.nixlore.dev>
References: <342285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342285#issuecomment-2353988357
X-GitHub-Login: kai-tub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, never mind. I got confused with firefly-iii and firefly-iii-data-importer error messages.
One can simply overlay `firefly-iii-data-importer` with the git commit from the previous version and it works.
Sorry for the noise :bow:
