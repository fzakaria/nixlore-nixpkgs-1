From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ex_doc: 0.34.1 -> 0.36.1
Date: Tue, 24 Dec 2024 15:30:22 +0000
Message-ID: <326025.c2561234365@nixpkgs.nixlore.dev>
In-Reply-To: <326025@nixpkgs.nixlore.dev>
References: <326025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326025#issuecomment-2561234365
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OTP 27.2 is still using 34.1, https://github.com/erlang/otp/blob/OTP-27.2/make/ex_doc_vsn

> I am unsure if I can blacklist this package from the update tooling?

We can probably stop the bot from updating by removing this line.
https://github.com/NixOS/nixpkgs/blob/d70bd19e0a38ad4790d3913bf08fcbfc9eeca507/pkgs/development/beam-modules/ex_doc/default.nix#L54
