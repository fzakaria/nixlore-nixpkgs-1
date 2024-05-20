From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenLDAP doesn't work with {CRYPT}
Date: Mon, 20 May 2024 20:34:28 +0000
Message-ID: <313224.c2121163859@nixpkgs.nixlore.dev>
In-Reply-To: <313224@nixpkgs.nixlore.dev>
References: <313224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313224#issuecomment-2121163859
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

{CRYPT} is actually a concrete scheme that was imported for compatibility with Linux passwd/shadow entries.

https://www.openldap.org/faq/data/cache/344.html
