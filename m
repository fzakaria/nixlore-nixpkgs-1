From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 24.11 keepassxc secret service integration using pinentry-gtk2 broken due to package upgrade
Date: Tue, 03 Dec 2024 07:27:19 +0000
Message-ID: <361151.c2513748262@nixpkgs.nixlore.dev>
In-Reply-To: <361151@nixpkgs.nixlore.dev>
References: <361151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361151#issuecomment-2513748262
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think libsecret is used for this kind of integration. We are still building all pinentry variants with libsecret support. I also think this is probably an upstream issue.
