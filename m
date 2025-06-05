From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: librewolf: native messaging hosts stopped working in 138
Date: Thu, 05 Jun 2025 12:52:41 +0000
Message-ID: <414205.c2944163474@nixpkgs.nixlore.dev>
In-Reply-To: <414205@nixpkgs.nixlore.dev>
References: <414205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414205#issuecomment-2944163474
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, thats it!! I ran into a similar issue and just symlinked `~/.librewolf/native-messaging-hosts -> .mozilla/native-messaging-hosts`, that made it work. Arguably a hack job.
