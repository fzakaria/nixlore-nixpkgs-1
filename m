From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anydesk: add missing dependencies
Date: Sat, 21 Dec 2024 09:44:05 +0000
Message-ID: <366250.c2558067109@nixpkgs.nixlore.dev>
In-Reply-To: <366250@nixpkgs.nixlore.dev>
References: <366250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366250#issuecomment-2558067109
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But thats nothing what we can fix right? closed source software 🤔

Most likely, but there's a chance it's using some environment variables from the user or it's lacking some. I've got a similar problem with another proprietary software, cisco packet tracer, which had colors messed up. The "fix" was to disable my QT dark theme (which just added some env vars).

Does it happen to you @shyim @JarvisCraft?
