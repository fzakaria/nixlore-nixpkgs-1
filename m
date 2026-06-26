From: "cynicsketch" <cynicsketch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/pam: no way to set rounds option
Date: Fri, 26 Jun 2026 15:00:37 +0000
Message-ID: <417428.c4810750683@nixpkgs.nixlore.dev>
In-Reply-To: <417428@nixpkgs.nixlore.dev>
References: <417428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417428#issuecomment-4810750683
X-GitHub-Login: cynicsketch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To anyone reading in the future: This is possible but poorly documented.

`security.pam.services.passwd.rules.password."unix".settings.rounds` works for this.
