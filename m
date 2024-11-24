From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5.qtwebengine: Fix build on darwin
Date: Sun, 24 Nov 2024 04:04:24 +0000
Message-ID: <358601.c2495791615@nixpkgs.nixlore.dev>
In-Reply-To: <358601@nixpkgs.nixlore.dev>
References: <358601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358601#issuecomment-2495791615
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fair enough. FWIW, I think we won‘t ship Qt 5 WebEngine in 25.05 due to the upcoming EOL, so it might not be worth spending too much time on it anyway.

@K900 Maybe we should just work to drop Qt 5 WebEngine early in the cycle? There’s no reasonable expectation that the KDE people are going to be able to keep adequately on top of Chromium security backports, right?
