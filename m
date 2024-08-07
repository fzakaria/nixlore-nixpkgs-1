From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: php: buildComposer does not output vendorHash
Date: Wed, 07 Aug 2024 12:37:39 +0000
Message-ID: <332989.c2273373406@nixpkgs.nixlore.dev>
In-Reply-To: <332989@nixpkgs.nixlore.dev>
References: <332989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332989#issuecomment-2273373406
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

The red message explains clearly the reasons. This issue has to be fixed upstream.

To verify by yourself, just clone the project and do `composer validate`.

If you don't want to let upstream know about the issue, you can disable the validation by adding the attribute `composerStrictValidation = true;` but I don't recommend that.
