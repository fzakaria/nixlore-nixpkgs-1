From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bubblejail: init at 0.9.4.1
Date: Thu, 16 Oct 2025 14:32:59 +0000
Message-ID: <373790.c3411210040@nixpkgs.nixlore.dev>
In-Reply-To: <373790@nixpkgs.nixlore.dev>
References: <373790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373790#issuecomment-3411210040
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i can't figure out why the `buildPythonPackage` won't wrap the `bubblewrap` executable in `bin/` with the dependencies like the manual says it will do.

edit: i think it might be because the file is not marked as executable.

edit: yes, that's it! it could presumably also be patched in the package's own build script, not sure which one is better
