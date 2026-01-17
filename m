From: "mjm" <mjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sabnzbd: module settings, secrets management
Date: Sat, 17 Jan 2026 14:59:43 +0000
Message-ID: <416165.c3763970069@nixpkgs.nixlore.dev>
In-Reply-To: <416165@nixpkgs.nixlore.dev>
References: <416165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416165#issuecomment-3763970069
X-GitHub-Login: mjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have an older state version and all default options, so allowConfigWrite is true. 

If I manually ran the config merge script without the pipe to install, then I can see it output the right thing. But with the pipe, it loses everything from /var/lib/sabnzbd/sabnzbd.ini. If I make it install to another location, then it's fine
