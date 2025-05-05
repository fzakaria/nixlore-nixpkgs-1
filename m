From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdePackages.akregator: Internal Browser Renderer Is Blank/Corrupted
Date: Mon, 05 May 2025 05:10:43 +0000
Message-ID: <404277.c2849931694@nixpkgs.nixlore.dev>
In-Reply-To: <404277@nixpkgs.nixlore.dev>
References: <404277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404277#issuecomment-2849931694
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you try running it with `QTWEBENGINE_CHROMIUM_FLAGS="--disable-gpu-compositing"`?
