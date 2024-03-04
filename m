From: "OEvgeny" <OEvgeny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thorium-browser: init at 120.0.6099.235
Date: Mon, 04 Mar 2024 20:24:04 +0000
Message-ID: <284085.c1977392543@nixpkgs.nixlore.dev>
In-Reply-To: <284085@nixpkgs.nixlore.dev>
References: <284085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284085#issuecomment-1977392543
X-GitHub-Login: OEvgeny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also tested the packaged version and it is lacking GPU support on my machine. Tested on AMD Ryzen 5 4600H. Here are my results from [chrome://gpu/](chrome://gpu/)

![Screenshot from 2024-03-04 12-23-57](https://github.com/NixOS/nixpkgs/assets/2841858/24908a9b-3467-4600-9b74-4985e5dc31fe)

I don't have any issues in other Chromium-based browsers. @ljuzig could you also test on your end? I'm curious if it's only my issue

Think worth to note that I'm using Wayland session with Gnome DE
