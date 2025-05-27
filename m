From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postfix: add slow domain
Date: Tue, 27 May 2025 14:53:21 +0000
Message-ID: <381789.c2912828897@nixpkgs.nixlore.dev>
In-Reply-To: <381789@nixpkgs.nixlore.dev>
References: <381789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381789#issuecomment-2912828897
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And to go even further, this is already a widespread use in several professional settings.

Would those professional settings not know how to configure it themselves? If we added shortcuts for every way somebody might want to run a mail server we'd have a huge, unmaintainable module. What makes this one special enough that the NixOS module needs to have an abstraction for it, while not special enough for such an abstraction to exist in postfix?
