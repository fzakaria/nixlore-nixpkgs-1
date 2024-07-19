From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: wayland (with environment.noXlibs)
Date: Fri, 19 Jul 2024 16:38:28 +0000
Message-ID: <328397.c2239612132@nixpkgs.nixlore.dev>
In-Reply-To: <328397@nixpkgs.nixlore.dev>
References: <328397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/328397#issuecomment-2239612132
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you try overlaying wayland using `withDocumentation = false`?
