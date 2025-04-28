From: "paperdigits" <paperdigits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darktable: missing map view
Date: Mon, 28 Apr 2025 15:47:54 +0000
Message-ID: <402543.c2835698668@nixpkgs.nixlore.dev>
In-Reply-To: <402543@nixpkgs.nixlore.dev>
References: <402543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402543#issuecomment-2835698668
X-GitHub-Login: paperdigits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey thanks for the report, looking into it now, it seems the removal of `libsoup` caused this.
