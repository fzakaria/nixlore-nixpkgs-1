From: "jcf" <jcf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clj-kondo attempting to access graalvm-ce
Date: Wed, 22 Nov 2023 14:54:41 +0000
Message-ID: <269029.c1822923678@nixpkgs.nixlore.dev>
In-Reply-To: <269029@nixpkgs.nixlore.dev>
References: <269029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269029#issuecomment-1822923678
X-GitHub-Login: jcf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problematic packages depend on the Oracle version of GraalVM.

https://github.com/NixOS/nixpkgs/pull/259639
