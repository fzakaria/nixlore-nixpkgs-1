From: "dav-wolff" <dav-wolff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] subfont: init at 7.2.1
Date: Thu, 10 Apr 2025 02:08:07 +0000
Message-ID: <397543.c2791369538@nixpkgs.nixlore.dev>
In-Reply-To: <397543@nixpkgs.nixlore.dev>
References: <397543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397543#issuecomment-2791369538
X-GitHub-Login: dav-wolff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There is no need to use let in.

There is a need to use `let in` for the version, as it is referenced multiple times. I was under the impression that this is preferred over using `rec` (https://nix.dev/guides/best-practices.html#recursive-attribute-set-rec) "Avoid rec. Use let ... in."

I moved the pname and src up into the `let in` block alongside the version because in my opinion this makes it more readable.
