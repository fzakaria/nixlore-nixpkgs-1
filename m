From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchurl: add passthru resolvedUrl
Date: Tue, 05 Aug 2025 17:43:21 +0000
Message-ID: <398843.c3156044096@nixpkgs.nixlore.dev>
In-Reply-To: <398843@nixpkgs.nixlore.dev>
References: <398843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398843#issuecomment-3156044096
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm a little sad we merged this. I like the idea of `url` being the real URL, and having `mirrorUrl` be the passthru for the fake `mirror://` URL if it exists.
