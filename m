From: "w-lfchen" <w-lfchen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obsidian: update hash
Date: Tue, 11 Jun 2024 19:41:42 +0000
Message-ID: <318699.c2161484489@nixpkgs.nixlore.dev>
In-Reply-To: <318699@nixpkgs.nixlore.dev>
References: <318699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318699#issuecomment-2161484489
X-GitHub-Login: w-lfchen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> specified: sha256-okN5e2jvDgTlMX6Ut11eiEQtXxl18bD7nZvTEeO/Rsw=

@s2514 you are not building off of this commit since this changes the hash to `sha256-ho8E2Iq+s/w8NjmxzZo/y5aj3MNgbyvIGjk3nSKPLDw=`, which is the correct one, as can be observed from you error message:
>  got: sha256-ho8E2Iq+s/w8NjmxzZo/y5aj3MNgbyvIGjk3nSKPLDw=
