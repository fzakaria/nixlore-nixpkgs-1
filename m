From: "cwp" <cwp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix venv creation in Python environments
Date: Sun, 04 Feb 2024 19:06:50 +0000
Message-ID: <275701.c1925883990@nixpkgs.nixlore.dev>
In-Reply-To: <275701@nixpkgs.nixlore.dev>
References: <275701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275701#issuecomment-1925883990
X-GitHub-Login: cwp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@3541 Nice, I do think that's the right approach

I've been digging into the python interpreter code to see exactly what it's doing with argv0. There seems to be a lot of special handling for PyLauncher, so that might be something we could exploit.
