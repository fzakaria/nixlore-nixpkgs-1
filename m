From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Avoid top-level `with ...;` in the OCaml packages in `pkgs/development/`
Date: Tue, 26 Mar 2024 14:31:27 +0000
Message-ID: <299056.c2020593443@nixpkgs.nixlore.dev>
In-Reply-To: <299056@nixpkgs.nixlore.dev>
References: <299056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299056#issuecomment-2020593443
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vbgl: from the PR cover letter

> I also preferred to inherit from `lib` in one place, rather than to have a mixture of `lib.thing` and `inherit (lib) thing`. I can drop those changes if package owners desire.
