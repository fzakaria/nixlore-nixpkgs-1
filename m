From: "Keyhenge" <Keyhenge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdePackages.akregator: Internal Browser Renderer Is Blank/Corrupted
Date: Tue, 06 May 2025 13:25:14 +0000
Message-ID: <404277.c2854577444@nixpkgs.nixlore.dev>
In-Reply-To: <404277@nixpkgs.nixlore.dev>
References: <404277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404277#issuecomment-2854577444
X-GitHub-Login: Keyhenge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related, as qutebrowser uses qtwebengine as well and has the same issues (appears blank) on my machine: https://github.com/qutebrowser/qutebrowser/issues/8535
At least there, I can use the workaround of disabling GBM rendering via `QTWEBENGINE_FORCE_USE_GBM=0` and falling back to Vulkan rendering, not sure if Akregator has the same/something similar.
