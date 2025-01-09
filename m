From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] color-scheme-generator: init at 0.9.2.1
Date: Thu, 09 Jan 2025 18:11:06 +0000
Message-ID: <367239.c2580959234@nixpkgs.nixlore.dev>
In-Reply-To: <367239@nixpkgs.nixlore.dev>
References: <367239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367239#issuecomment-2580959234
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Publishing to the NUR is relatively easy.

1. Generate your personal nur-packages using the template https://github.com/nix-community/nur-packages-template
2. Make a PR to the NUR repo adding your metadata.
3. Put your package definition from this PR into your nur-packages repo. Works exactly the same as here.
4. Add a line to `default.nix` to define your package.
5. Push and wait for NUR to update (<5 minutes once your PR from step 2 is accepted).
