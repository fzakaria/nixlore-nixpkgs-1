From: "mjm" <mjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Bcachefs unlock generator
Date: Mon, 30 Sep 2024 23:45:43 +0000
Message-ID: <345207.c2384480188@nixpkgs.nixlore.dev>
In-Reply-To: <345207@nixpkgs.nixlore.dev>
References: <345207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345207#issuecomment-2384480188
X-GitHub-Login: mjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't really want to use this yet because it breaks Clevis. I'm not personally attached to Clevis specifically (though maybe someone is), but rather I want some mechanism to use TPM to provide the passphrase. A systemd credential could also work for that if the generator supported it. I suppose I could override the unit to add the credential and change the `ExecStart` to use it, but that's a little more invasive than I'd like to be.

Do you have plans for automatic unlock?
