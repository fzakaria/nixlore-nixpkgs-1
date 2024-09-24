From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: add a warning about its experimental state
Date: Tue, 24 Sep 2024 18:18:43 +0000
Message-ID: <344251.c2371992343@nixpkgs.nixlore.dev>
In-Reply-To: <344251@nixpkgs.nixlore.dev>
References: <344251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344251#issuecomment-2371992343
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I do see value in the low-effort warning, though, even if it is an ugly solution.

I'm not against this, I just think doing it at evaluation time has some potential problems and would be really easy to miss.

> IIRC ofborg will now complain about any usages of the package.

This sounds bad, but I don't understand what it means exactly.
