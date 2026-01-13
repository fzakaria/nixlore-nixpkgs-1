From: "JulWas797" <JulWas797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jetbrains.goland: full line inference not working
Date: Tue, 13 Jan 2026 07:10:26 +0000
Message-ID: <399315.c3742393114@nixpkgs.nixlore.dev>
In-Reply-To: <399315@nixpkgs.nixlore.dev>
References: <399315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399315#issuecomment-3742393114
X-GitHub-Login: JulWas797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've had an exact same issue under IntelliJ IDEA,  simply enabling nix-ld (`programs.nix-ld.enable = true;`) fixed it.
