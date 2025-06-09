From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/nixpkgs-vet: fix random errors
Date: Mon, 09 Jun 2025 16:10:09 +0000
Message-ID: <413239.c2956248298@nixpkgs.nixlore.dev>
In-Reply-To: <413239@nixpkgs.nixlore.dev>
References: <413239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413239#issuecomment-2956248298
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunate. I wonder if the shenanigans we use to invoke Nix as a tool vs. as a builder are the ones that trigger this unfortunate behavior. Because it's so inconsistent, it has to be a race somewhere with something, I would think.
