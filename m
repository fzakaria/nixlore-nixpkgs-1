From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ollama: add option for `HSA_OVERRIDE_GFX_VERSION`
Date: Wed, 24 Jul 2024 00:35:18 +0000
Message-ID: <321664.c2246633870@nixpkgs.nixlore.dev>
In-Reply-To: <321664@nixpkgs.nixlore.dev>
References: <321664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321664#issuecomment-2246633870
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FYI - I think this may have broken existing users that set environmentVariables.HSA_OVERRIDE_GFX_VERSION since this now overwrites that value rather than defaulting to what the user had already set.

It only sets the value when the new option is set to something other than `null`.
