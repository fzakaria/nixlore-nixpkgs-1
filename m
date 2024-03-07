From: "davidkna" <davidkna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] syncthingtray: install app bundle in `/Applications`
Date: Thu, 07 Mar 2024 09:26:24 +0000
Message-ID: <293766.c1983083592@nixpkgs.nixlore.dev>
In-Reply-To: <293766@nixpkgs.nixlore.dev>
References: <293766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293766#issuecomment-1983083592
X-GitHub-Login: davidkna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated my original commit to also add the binary in the app bundle to `$out/bin` to make it available on `$PATH` like on other platforms.
