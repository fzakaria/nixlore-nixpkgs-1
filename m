From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdt-language-server: 1.26.0 -> 1.31.0, use upstream wrapper
Date: Tue, 09 Jan 2024 17:29:51 +0000
Message-ID: <279285.c1883488657@nixpkgs.nixlore.dev>
In-Reply-To: <279285@nixpkgs.nixlore.dev>
References: <279285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279285#issuecomment-1883488657
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wow I completely blanked about the commit message, thanks for pointing it out.

Regarding the error, this is because the new wrapper now expects `java` to be in your `PATH` or `JAVA_PATH`. This does differ from the old behavior which pulls in `jdk` into the derivation. Do you think it would be good to replicate that old behavior?
