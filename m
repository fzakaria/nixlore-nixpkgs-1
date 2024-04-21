From: "mksafavi" <mksafavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lms: init at 3.51.1
Date: Sun, 21 Apr 2024 13:34:48 +0000
Message-ID: <305308.c2068045877@nixpkgs.nixlore.dev>
In-Reply-To: <305308@nixpkgs.nixlore.dev>
References: <305308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305308#issuecomment-2068045877
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have two issues with this.
1. After installing it, bin files aren't available in shell. I think I'm missing something in `wrapProgram`. 
2. The systemd service doesn't work. It's missing the `ExecStart=` line.
