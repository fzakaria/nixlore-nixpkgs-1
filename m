From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gimp3: not available on darwin platform
Date: Sat, 25 Oct 2025 07:31:52 +0000
Message-ID: <411189.c3446062850@nixpkgs.nixlore.dev>
In-Reply-To: <411189@nixpkgs.nixlore.dev>
References: <411189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411189#issuecomment-3446062850
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar Instead of doing `platforms = lib.platforms.linux` why don't you mark it `meta.broken = lib.platforms.darwin`?
