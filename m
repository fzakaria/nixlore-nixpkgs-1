From: "Emaleth" <Emaleth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Trenchbroom
Date: Mon, 27 Nov 2023 17:20:41 +0000
Message-ID: <268274.c1828288075@nixpkgs.nixlore.dev>
In-Reply-To: <268274@nixpkgs.nixlore.dev>
References: <268274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268274#issuecomment-1828288075
X-GitHub-Login: Emaleth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are you running Wayland by any chance? I just hit this. Switching to X11 fixed it:
> ```
> QT_QPA_PLATFORM=xcb trenchbroom
> ```

Yes, this seems to be exactly the issue. Thanks!
