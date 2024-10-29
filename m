From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `recutils`: Encryption support, UUID support, Bash builtins
Date: Tue, 29 Oct 2024 19:05:19 +0000
Message-ID: <351773.c2445108444@nixpkgs.nixlore.dev>
In-Reply-To: <351773@nixpkgs.nixlore.dev>
References: <351773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351773#issuecomment-2445108444
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm unsure what the correct commit message format is for non-version updates is so let me know if there's a more descriptive message.
As for the feature flags, the UUID support is not actually guarded by a `./configure` flag. Perhaps it should always be enabled.
