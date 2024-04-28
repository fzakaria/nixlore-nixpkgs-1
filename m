From: "Kitt3120" <Kitt3120@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] inputmodule: init inputmodule-control (pkg), init inputmodule (module)
Date: Sun, 28 Apr 2024 10:49:30 +0000
Message-ID: <307293.c2081431951@nixpkgs.nixlore.dev>
In-Reply-To: <307293@nixpkgs.nixlore.dev>
References: <307293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307293#issuecomment-2081431951
X-GitHub-Login: Kitt3120
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can anyone help me on the ofborg-eval check? I don't really get why it fails.

> … while evaluating the attribute 'cargoDeps' of the derivation 'inputmodule-control-0.2.0'

Edit: Seems like I fixed it. I had to include the Cargo.lock file and reference it locally. Previously, I referenced it by `${src}/Cargo.lock`, which worked locally but apparently caused problems with ofborg's check.
