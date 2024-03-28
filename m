From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.pathlib-abc: 0.1.1 -> 0.2.0
Date: Thu, 28 Mar 2024 17:08:30 +0000
Message-ID: <299290.c2025712708@nixpkgs.nixlore.dev>
In-Reply-To: <299290@nixpkgs.nixlore.dev>
References: <299290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299290#issuecomment-2025712708
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Everything on 3.12 is broken, granted. Spacy simply needed a dependency relaxed.

Pathy is the only direct consumer of pathlib-abc, which in turn spacy depends upon.
