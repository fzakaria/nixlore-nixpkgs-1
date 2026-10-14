From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: GTK 2 removal
Date: Wed, 14 Oct 2026 15:44:21 +0000
Message-ID: <410814.c6172257371@nixpkgs.nixlore.dev>
In-Reply-To: <410814@nixpkgs.nixlore.dev>
References: <410814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410814#issuecomment-6172257371
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The factor-lang update in #573955 brings GTK 4 support. Due to the nature of the package, being a compiler, I'm dragging old versions along for one release cycle. So, I've marked them for removal in 27.05. I suggest discussions around the retirement to be held in the factor-lang PR.
