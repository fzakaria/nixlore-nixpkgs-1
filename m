From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] badvpn: drop
Date: Fri, 11 Dec 2026 22:40:45 +0000
Message-ID: <601011.c7637369316@nixpkgs.nixlore.dev>
In-Reply-To: <601011@nixpkgs.nixlore.dev>
References: <601011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601011#issuecomment-7637369316
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Everybody paying attention knows that e.g. Ghostscript has security problems if used in a security-unconscious way. For some reason I have yet to see people to care, and in case of Ghostscript even ended up asking Discourse module maintainers how sure they are that whatever untrusted input gets to Ghostscript is insufficient for a problem. Unlike that, mass application of formal rules is attractive.

Doesn't make forcing routing between two not-maximally-adversarial subnets to go through an SSH tunnel useless. Yeah, if the SOCKS server is untrusted and not your local SSH client, then it is pretty surely a bad idea on the scale of running LibreOffice unsandboxed on downloaded documents.
