From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/users-groups: dump values of password options if multiple options have definitions
Date: Thu, 17 Oct 2024 15:56:55 +0000
Message-ID: <349308.c2419929802@nixpkgs.nixlore.dev>
In-Reply-To: <349308@nixpkgs.nixlore.dev>
References: <349308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349308#issuecomment-2419929802
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe we should hide passwords, but eh.

I mean, `password` should only be used for testing environments anyways (and if it's used, there's no point in suppressing it then in e.g. CI logs I'd argue).

Fine with being overruled on that, though.
