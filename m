From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: graalvm-ce: libstdc++.so.6 is not available to JNI Libraries
Date: Wed, 06 Dec 2023 17:34:48 +0000
Message-ID: <272464.c1843356193@nixpkgs.nixlore.dev>
In-Reply-To: <272464@nixpkgs.nixlore.dev>
References: <272464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272464#issuecomment-1843356193
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does this happen with any JVM from Nixpkgs?

I don't know how JNI works but if it relies on a dynamic linker, it will not work. Just like any other FHS-assuming binary out there.
