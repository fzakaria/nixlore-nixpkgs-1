From: "danc86" <danc86@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: librewolf: native messaging hosts stopped working in 138
Date: Thu, 05 Jun 2025 11:41:45 +0000
Message-ID: <414205.c2943846931@nixpkgs.nixlore.dev>
In-Reply-To: <414205@nixpkgs.nixlore.dev>
References: <414205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414205#issuecomment-2943846931
X-GitHub-Login: danc86
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, forgot to say that I have librewolf 138.0.4-1, I see that 139 has been merged but I am a little bit behind. Not sure if anything may have changed again in 139.

Are your native messaging hosts in `$HOME/.mozilla/native-messaging-hosts` or `$HOME/.librewolf/native-messaging-hosts`? If you `strace -f -e file -o strace.log librewolf` which directory can you see it loading native messaging hosts from?
