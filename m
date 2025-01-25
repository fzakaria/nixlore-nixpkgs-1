From: "nickodei" <nickodei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: roslyn-ls: readonly filesystem error (on NixOS) because of cache folder created in nix store
Date: Sat, 25 Jan 2025 10:57:13 +0000
Message-ID: <376199.c2613926892@nixpkgs.nixlore.dev>
In-Reply-To: <376199@nixpkgs.nixlore.dev>
References: <376199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/376199#issuecomment-2613926892
X-GitHub-Login: nickodei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, I think you are completely correct. Wasn't event looking at the output with the socket message. I didn't manage to get the `roslyn.nvim` plugin working and when I saw this error message, I assumed that the `LanguageServer` didn't start correctly. 

To be fair, I used an older version of this package and even without the error, it didn't work. So I should have been more suspicious.
