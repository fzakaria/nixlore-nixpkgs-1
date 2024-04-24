From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gamin, fileschanged: remove
Date: Wed, 24 Apr 2024 10:39:06 +0000
Message-ID: <305197.c2074647648@nixpkgs.nixlore.dev>
In-Reply-To: <305197@nixpkgs.nixlore.dev>
References: <305197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305197#issuecomment-2074647648
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this breaks evaluation of `gnome_vfs`.

That should be removed too but Java depends on it and it will need to be removed there (see also https://github.com/NixOS/nixpkgs/pull/73407).
