From: "dimitarg" <dimitarg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Keyboard not working when prompted for LUKS password
Date: Mon, 01 Apr 2024 12:33:34 +0000
Message-ID: <297538.c2029688194@nixpkgs.nixlore.dev>
In-Reply-To: <297538@nixpkgs.nixlore.dev>
References: <297538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297538#issuecomment-2029688194
X-GitHub-Login: dimitarg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While upgrading my system, I experienced the same issue on different hardware a while ago, so I reverted that upgrade. Subsequent upgrade to `d8fe5e6c92d0d190646fb9f1056741a229980089` from nixos-unstable fixed the issue for me, in case that helps. (this is the latest version of the nixos-unstable channel at the time of writing this message, if you're using channels.)
