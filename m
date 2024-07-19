From: "rafaelrc7" <rafaelrc7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkl: init at 0.26.2
Date: Fri, 19 Jul 2024 23:23:46 +0000
Message-ID: <286658.c2240624351@nixpkgs.nixlore.dev>
In-Reply-To: <286658@nixpkgs.nixlore.dev>
References: <286658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286658#issuecomment-2240624351
X-GitHub-Login: rafaelrc7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@chayleaf Oh, I see you were also working on this, thanks!

I managed to build it using the `pkl-cli:javaExecutable` target. The commit I just pushed works and builds successfully. I also patched the source code to generate the executable with the proper java path, instead of patching the executable after the fact. But I understand you managed to make the whole build work? I will take a look into your changes.
