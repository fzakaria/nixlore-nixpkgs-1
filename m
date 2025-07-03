From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rundeck-cli: replace `jdk` with `jre11_minimal_headless`
Date: Thu, 03 Jul 2025 16:53:34 +0000
Message-ID: <422077.c3032937357@nixpkgs.nixlore.dev>
In-Reply-To: <422077@nixpkgs.nixlore.dev>
References: <422077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422077#issuecomment-3032937357
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> rundeck-cli 2.0.9 is now fully compatible with java 11. 

I added `jre11_minimal`, it was not available.

> I don't follow AUR updates. 

I don't either, but it is usually my favorite "go-to" destination when I need some inspiration and when I don't know anything about the ecosystem or the package.

> Also, since this is a sensitive application, I prefer it to be on a specific version of Java, as I did with Java 11.

Fair enough, that's the reason why I added `jre11_minimal`.

My question is: Do you think it is OK to switch from a JDK to a JRE? It makes a significant difference when bundling the app in a container. (570MB -> 70MB)
