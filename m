From: "CrystalSplitter" <CrystalSplitter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdePackages.akregator: Internal Browser Renderer Is Blank/Corrupted
Date: Mon, 05 May 2025 05:16:50 +0000
Message-ID: <404277.c2849937719@nixpkgs.nixlore.dev>
In-Reply-To: <404277@nixpkgs.nixlore.dev>
References: <404277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404277#issuecomment-2849937719
X-GitHub-Login: CrystalSplitter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you try running it with `QTWEBENGINE_CHROMIUM_FLAGS="--disable-gpu-compositing"`?

Works perfectly! Pretty clear compositing issue then?

![Image](https://github.com/user-attachments/assets/f920e210-f913-4901-9891-eeb9ce36d303)
