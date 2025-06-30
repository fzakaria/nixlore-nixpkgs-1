From: "Bricklou" <Bricklou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microsoft-edge: refresh package
Date: Mon, 30 Jun 2025 09:09:49 +0000
Message-ID: <421185.c3018385408@nixpkgs.nixlore.dev>
In-Reply-To: <421185@nixpkgs.nixlore.dev>
References: <421185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421185#issuecomment-3018385408
X-GitHub-Login: Bricklou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On my side, I'm not sure about this refactor. A lot of dependencies seems to be removed (like all the qt plugins or all the wayland/ozone packages) without really knowing the consequences afterward. (Please explain me if I missed something)
