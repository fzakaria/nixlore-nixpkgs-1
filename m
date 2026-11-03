From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: GTK 2 removal
Date: Tue, 03 Nov 2026 22:40:30 +0000
Message-ID: <410814.c6617314589@nixpkgs.nixlore.dev>
In-Reply-To: <410814@nixpkgs.nixlore.dev>
References: <410814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410814#issuecomment-6617314589
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gtk2 doesn't actually fail to build yet. You'll lose compile caches and build from source, but *if you want to* you can just allow broken and continue. That said, i don't see how the settings app going unsupported due to gtk2 deprecation actually stops you from using 470 *drivers*. The driver should mostly work, with or without settings app?
