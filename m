From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages: allow one level of introspection before applying __attrsFailEvaluation
Date: Fri, 26 Jul 2024 16:02:40 +0000
Message-ID: <324675.c2253059656@nixpkgs.nixlore.dev>
In-Reply-To: <324675@nixpkgs.nixlore.dev>
References: <324675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324675#issuecomment-2253059656
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I accidentally removed `recurseIntoAttrs` for coqPackages. @mweinelt fixed it in #330205.
