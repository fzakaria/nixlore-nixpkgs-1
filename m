From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maven.buildMaven: drop
Date: Tue, 26 Nov 2024 01:51:59 +0000
Message-ID: <358562.c2499411381@nixpkgs.nixlore.dev>
In-Reply-To: <358562@nixpkgs.nixlore.dev>
References: <358562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358562#issuecomment-2499411381
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Concerning the redirects, IIUC there's a place for parking deprecated attribute paths. Maintainers deprecate library functions and packages now and then, this should be similar, right?

If not, it should be possible to create an anchor on the release note entry (not sure though, haven't tried that yet). This situation is exactly what the redirect guards are made for, and I strongly recommend using them.
