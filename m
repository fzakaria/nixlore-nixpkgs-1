From: "Daholli" <Daholli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyfa: init at 2.60.1
Date: Mon, 23 Sep 2024 22:53:37 +0000
Message-ID: <314934.c2369697921@nixpkgs.nixlore.dev>
In-Reply-To: <314934@nixpkgs.nixlore.dev>
References: <314934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314934#issuecomment-2369697921
X-GitHub-Login: Daholli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Has something changed about the way appimages get wrapped in the last months? 

I am a bit surprised how it stopped working after previously working, generally I was also under the assumption that all binaries that are needed for a appimage are bundled within, so the webkitgtk should be part of the binary and thus also referenced correctly. 
I can try moving back to KDE for you so i can help test, but for some reason pyfa does not like xcb wayland on my machine
