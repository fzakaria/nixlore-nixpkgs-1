From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenLDAP doesn't work with {CRYPT}
Date: Mon, 20 May 2024 20:26:28 +0000
Message-ID: <313224.c2121152779@nixpkgs.nixlore.dev>
In-Reply-To: <313224@nixpkgs.nixlore.dev>
References: <313224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313224#issuecomment-2121152779
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think we support weak ciphers any longer. :thinking: 

Can you rebuild openldap against libxcrypt-legacy and try again?
