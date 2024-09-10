From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `pygobject3` doesn't really seem to work
Date: Tue, 10 Sep 2024 21:37:23 +0000
Message-ID: <341038.c2342054381@nixpkgs.nixlore.dev>
In-Reply-To: <341038@nixpkgs.nixlore.dev>
References: <341038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341038#issuecomment-2342054381
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would say the example should not work without also adding `glib` to `packages` explicitly.

Docs might need adjusting to make it clear.
