From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: winbox4: crashes on Wayland du to missing dependencies
Date: Wed, 21 May 2025 18:15:55 +0000
Message-ID: <408853.c2898835690@nixpkgs.nixlore.dev>
In-Reply-To: <408853@nixpkgs.nixlore.dev>
References: <408853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/408853#issuecomment-2898835690
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

WinBox 4 ships with a statically linked Qt distribution. I am not sure if we can conceivable provide qtwayland for whatever version of Qt they are using
