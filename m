From: "gvolpe" <gvolpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appimageTools: add postExtract option
Date: Wed, 18 Oct 2023 09:27:32 +0000
Message-ID: <261190.c1768049034@nixpkgs.nixlore.dev>
In-Reply-To: <261190@nixpkgs.nixlore.dev>
References: <261190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261190#issuecomment-1768049034
X-GitHub-Login: gvolpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alyssais great suggestion, I like `postExtract` better 👍🏽 

I initially went with `extraCommands` similarly to how `buildFHSEnv` expects it, but yours is much clearer, will change it.
