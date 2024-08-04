From: "lierdakil" <lierdakil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing mdcheck script
Date: Sun, 04 Aug 2024 05:22:11 +0000
Message-ID: <332096.c2267344315@nixpkgs.nixlore.dev>
In-Reply-To: <332096@nixpkgs.nixlore.dev>
References: <332096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332096#issuecomment-2267344315
X-GitHub-Login: lierdakil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The point is, currently, broken systemd units are installed. Also, their presence creates a false impression that periodic scrubbing happens on NixOS, which it absolutely does not because the script that does the actual work is nowhere to be found. How exactly that is fixed is secondary, but it needs to be fixed.
