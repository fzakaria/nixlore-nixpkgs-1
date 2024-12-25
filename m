From: "ShadowRZ" <ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: jetbrains.idea-community
Date: Wed, 25 Dec 2024 10:35:11 +0000
Message-ID: <367486.c2561827020@nixpkgs.nixlore.dev>
In-Reply-To: <367486@nixpkgs.nixlore.dev>
References: <367486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367486#issuecomment-2561827020
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also me in https://github.com/NixOS/nixpkgs/pull/365991#issuecomment-2560985784

The IDEA build process is likely sensitive to the Kotlin compiler version to an extent. There's a specified a Kotlin version in IDEA / PyCharm community source code (`https://cache-redirector.jetbrains.com/maven.pkg.jetbrains.space/kotlin/p/kotlin/kotlin-ide-plugin-dependencies/org/jetbrains/kotlin/kotlin-dist-for-ide/{version}/kotlin-dist-for-ide-{version}.jar`), I think build process should use this one instead?
