From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_xanmod, linux_xanmod_latest: 2025-03-07
Date: Wed, 12 Mar 2025 14:23:50 +0000
Message-ID: <388171.c2718071950@nixpkgs.nixlore.dev>
In-Reply-To: <388171@nixpkgs.nixlore.dev>
References: <388171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388171#issuecomment-2718071950
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those are just upstream prebuilts. We build the kernel ourselves.

Applying arch-specific compiler optimisations has been shown to *decrease* performance slightly, so there isn't a point in doing this but if you really wanted to, you could just override the derivation to "optimise" for your preferred arch.
