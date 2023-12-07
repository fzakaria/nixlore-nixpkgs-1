From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: graalvm-ce: libstdc++.so.6 is not available to JNI Libraries
Date: Thu, 07 Dec 2023 12:45:09 +0000
Message-ID: <272464.c1845280314@nixpkgs.nixlore.dev>
In-Reply-To: <272464@nixpkgs.nixlore.dev>
References: <272464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272464#issuecomment-1845280314
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, when I use the jdk from nixpkgs the program works as expected. I tested it with `nix-shell -i bash -p jdk21 maven`
