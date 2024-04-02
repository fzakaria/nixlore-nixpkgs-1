From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librsvg: 2.57.1 -> 2.57.2
Date: Tue, 02 Apr 2024 21:27:17 +0000
Message-ID: <296252.c2033129107@nixpkgs.nixlore.dev>
In-Reply-To: <296252@nixpkgs.nixlore.dev>
References: <296252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296252#issuecomment-2033129107
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked the diff and missed it too 🤷‍♀️ Looking at the [rest of the changes](https://github.com/GNOME/librsvg/compare/2.57.2...2.57.92), they are fine too. The library no longer depends on gdk-pixbuf for loading images but I do not think it will allow us to do any cleanups as the loader is still build as a part of the package.
