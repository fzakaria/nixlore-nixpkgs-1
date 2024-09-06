From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libllvm/libclang debug symbol in llvmPackages
Date: Fri, 06 Sep 2024 16:31:06 +0000
Message-ID: <339937.c2334421769@nixpkgs.nixlore.dev>
In-Reply-To: <339937@nixpkgs.nixlore.dev>
References: <339937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339937#issuecomment-2334421769
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok yeah, looking into it more I agree. I though this was meaning debug symbols straight into the binary. If it's separate then that'll be a separate derivation and we should be good there.
