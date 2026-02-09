From: "strangeglyph" <strangeglyph@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sabnzbd: module settings, secrets management
Date: Mon, 09 Feb 2026 18:39:53 +0000
Message-ID: <416165.c3873316629@nixpkgs.nixlore.dev>
In-Reply-To: <416165@nixpkgs.nixlore.dev>
References: <416165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416165#issuecomment-3873316629
X-GitHub-Login: strangeglyph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, thanks for raising that, that didn't pop up during my tests because I already had a config file laying around. As a workaround, you can `touch /var/lib/sabnzbd/sabnzbd.ini` for now
