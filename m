From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/profiles/hardened: don't enable by default
Date: Wed, 19 Feb 2025 17:06:31 +0000
Message-ID: <383422.c2669250493@nixpkgs.nixlore.dev>
In-Reply-To: <383422@nixpkgs.nixlore.dev>
References: <383422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383422#issuecomment-2669250493
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It wasn't an accident. Imports cannot be made variable with the option system, which is why I introduced this option as an disable option. When importing the profile, it should have been enabled, because otherwise this is a breaking change.
