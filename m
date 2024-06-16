From: "ShadowRZ" <ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains.{idea,pycharm}-community-src: 2023.3.2 -> 2024.1.3
Date: Sun, 16 Jun 2024 01:56:11 +0000
Message-ID: <316185.r2121069003@nixpkgs.nixlore.dev>
In-Reply-To: <316185@nixpkgs.nixlore.dev>
References: <316185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316185#pullrequestreview-2121069003
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> build log: https://gist.github.com/NyCodeGHG/19e6192d7155e0dfe921372db8f8e1d3 

👀 Seems like JetBrains JDK has been upgraded to 21 and broke IDEA build. It can compile on my machine as it's still using JDK 17.

I'm not sure if I can make it compile under JDK 21.
