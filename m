From: "NovusTheory" <NovusTheory@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] electron_30-bin: mark as insecure because it's EOL, electron-source.electron_30: remove as it's EOL
Date: Wed, 23 Oct 2024 00:15:53 +0000
Message-ID: <350549.c2430545645@nixpkgs.nixlore.dev>
In-Reply-To: <350549@nixpkgs.nixlore.dev>
References: <350549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350549#issuecomment-2430545645
X-GitHub-Login: NovusTheory
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @NovusTheory is ytmdesktop in a position to cut a release with its latest changes (notably, electron 33)?

@cjshearer I was mostly working on and waiting on some feature branches to be ready and merging everything in for a 2.1 release but I can look over getting a patch release of 2.0.6 pushed which can at least upgrade electron to 33 at minimum in the stable builds. Our dev branch already has the app updated to electron 33 so we should be ready in that sense.
