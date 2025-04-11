From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] OCaml: default to version 5.3
Date: Fri, 11 Apr 2025 07:24:11 +0000
Message-ID: <397478.c2796072519@nixpkgs.nixlore.dev>
In-Reply-To: <397478@nixpkgs.nixlore.dev>
References: <397478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397478#issuecomment-2796072519
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you have some spare time, you can file a bug report against nixfmt (the last argument to lib.throwIf should not be indented).

This not a bug. Nixfmt is not reponsible for making every Nixpkgs idiosyncracy look good, and either way it has no means of doing that without resorting to static code analysis
