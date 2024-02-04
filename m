From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The default java version in nixpkgs is EOL and insecure.
Date: Sun, 04 Feb 2024 14:52:25 +0000
Message-ID: <280901.c1925783182@nixpkgs.nixlore.dev>
In-Reply-To: <280901@nixpkgs.nixlore.dev>
References: <280901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280901#issuecomment-1925783182
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @Infinidoge for your work in #286267.

This still leaves the question about what to do with JavaFX/OpenJFX that are also (probably) out of date. 

Considering they're much less used, would it make sense to mark them as insecure/unsupported for now, at least until someone with interest enough in them decides to adopt those packages?
