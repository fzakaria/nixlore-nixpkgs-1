From: "overcome-glue-move" <overcome-glue-move@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: path-of-building: does not render on Wayland
Date: Thu, 30 Oct 2025 23:52:17 +0000
Message-ID: <416014.c3470737190@nixpkgs.nixlore.dev>
In-Reply-To: <416014@nixpkgs.nixlore.dev>
References: <416014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416014#issuecomment-3470737190
X-GitHub-Login: overcome-glue-move
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had the same issue, also on Nvidia drivers tried with stable first (570.195.03), then upgraded to unstable (580.95.05) - that does not seem to have changed anything.

But then I solved it by running it with
`QT_QPA_PLATFORM=xcb pobfrontend`
