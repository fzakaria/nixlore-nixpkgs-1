From: "adminy" <adminy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sddm: black screen on nvidia with kernel 6.12
Date: Sun, 24 Nov 2024 21:05:14 +0000
Message-ID: <358262.c2496236447@nixpkgs.nixlore.dev>
In-Reply-To: <358262@nixpkgs.nixlore.dev>
References: <358262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358262#issuecomment-2496236447
X-GitHub-Login: adminy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

can you try out Ly session manager? I also had black screen issues on 6.12 but it seems that with Ly its working.
```nix
services.displayManager = {
  enable = true;
  ly.enable = true;
};
```
