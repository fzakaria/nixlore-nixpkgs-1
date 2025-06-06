From: "chetgurevitch" <chetgurevitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] util-linux: restrict X-mount.subdir to real mounts
Date: Fri, 06 Jun 2025 07:34:59 +0000
Message-ID: <414405.c2948369403@nixpkgs.nixlore.dev>
In-Reply-To: <414405@nixpkgs.nixlore.dev>
References: <414405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414405#issuecomment-2948369403
X-GitHub-Login: chetgurevitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I'm planning to make a blog post this weekend and just tell people to patch it or deal with the errors for now, these ones don't prevent boot. I saw the passthru solution but considering systemd is one of the packages I don't think it'd really save that much on the builds for the complexity lol, already need to cover custom install media, module replacement, and package overlays.
