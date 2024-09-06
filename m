From: "ksyx" <ksyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libllvm/libclang debug symbol in llvmPackages
Date: Fri, 06 Sep 2024 00:47:43 +0000
Message-ID: <339937.c2332971770@nixpkgs.nixlore.dev>
In-Reply-To: <339937@nixpkgs.nixlore.dev>
References: <339937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339937#issuecomment-2332971770
X-GitHub-Login: ksyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes as mentioned it might be desirable to use `separateDebugInfo` to have a separate debug output that can be downloaded on demand by tools like `nixseparatedebuginfod`, as described in https://nixos.wiki/wiki/Debug_Symbols#Packages_with_a_debug_output.

Thanks for the super fast reply btw
