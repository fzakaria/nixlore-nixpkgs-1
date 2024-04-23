From: "aalmiray" <aalmiray@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: JReleaser
Date: Tue, 23 Apr 2024 15:58:55 +0000
Message-ID: <303400.c2072812846@nixpkgs.nixlore.dev>
In-Reply-To: <303400@nixpkgs.nixlore.dev>
References: <303400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303400#issuecomment-2072812846
X-GitHub-Login: aalmiray
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tis why we provide convenience binaries alongside metadata for verifying their origin and integrity, so that others may consume them directly and skip building from source when such option exists. 

Whether the single JAR (jreleaser-tool-provider) or the generic ZIP is consumed is up to a preference, as the latter contains additional files such as licenses and launcher scripts.
