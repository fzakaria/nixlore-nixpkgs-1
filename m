From: "imadnyc" <imadnyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Plasticity
Date: Tue, 27 Feb 2024 19:56:11 +0000
Message-ID: <290204.c1967490327@nixpkgs.nixlore.dev>
In-Reply-To: <290204@nixpkgs.nixlore.dev>
References: <290204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290204#issuecomment-1967490327
X-GitHub-Login: imadnyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@haakemon I might have messed up the substitute of the `.desktop`, can you try running the binary with the `--use-gl=desktop` flag? As far as I can tell by default it uses software rendering but the flag lets it use the opengl that it's packaged with. I also have terrible framerates with that `readPixels` error but with the flag it's smooth.
