From: "lions-tech" <lions-tech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: wayland (with environment.noXlibs)
Date: Fri, 19 Jul 2024 16:44:50 +0000
Message-ID: <328397.c2239620482@nixpkgs.nixlore.dev>
In-Reply-To: <328397@nixpkgs.nixlore.dev>
References: <328397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/328397#issuecomment-2239620482
X-GitHub-Login: lions-tech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did you try overlaying wayland using `withDocumentation = false`?

Yes, this is my current workaround. I still think this is a problem, esp. because this is caused by setting two options which seem completely unrelated. Also it is not obvious from wayland's derivation, that it requires gd with `withXorg = true` for building the docs.
