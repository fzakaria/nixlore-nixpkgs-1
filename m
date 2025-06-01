From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pyrefly: init at 0.17.1
Date: Sun, 01 Jun 2025 21:46:48 +0000
Message-ID: <412863.c2927950007@nixpkgs.nixlore.dev>
In-Reply-To: <412863@nixpkgs.nixlore.dev>
References: <412863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412863#issuecomment-2927950007
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting. I didn't know that the PyPI version has the lockfile - that is a very peculiar choice IMO. (We normally prefer packaging software directly from source, but I guess we can make an exception for this one.) I think the Python stuff is mainly for using Pyrefly as a wheel (Python library)? I'm not sure *how*, but it does appear to be something upstream supports. In that case, then I think it's fair to build this as a Python + Maturin package instead.
