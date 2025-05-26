From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] defuddle-cli: init at 0.6.4
Date: Mon, 26 May 2025 07:46:33 +0000
Message-ID: <410237.c2908877431@nixpkgs.nixlore.dev>
In-Reply-To: <410237@nixpkgs.nixlore.dev>
References: <410237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410237#issuecomment-2908877431
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nothing to say, works ootb! Maybe consider using `finalAttrs` instead of `rec`?

They can have different idea when only consumer is `version` in `tag`. It's not very efficient after all.
