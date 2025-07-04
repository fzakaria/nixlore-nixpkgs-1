From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lint on broken recursion structure
Date: Fri, 04 Jul 2025 21:53:57 +0000
Message-ID: <312345.c3037293937@nixpkgs.nixlore.dev>
In-Reply-To: <312345@nixpkgs.nixlore.dev>
References: <312345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312345#issuecomment-3037293937
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that extendMkDerivation has landed, and the various build helpers are all gaining good overrideAttrs and finalAttrs support, I think nixpkgs-vet is now in a fine place to make this sort of assertion.
