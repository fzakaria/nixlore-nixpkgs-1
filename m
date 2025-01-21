From: "uncenter" <uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lune: use new darwin sdk pattern, fix x86_64-darwin build
Date: Tue, 21 Jan 2025 20:50:00 +0000
Message-ID: <375508.c2605710525@nixpkgs.nixlore.dev>
In-Reply-To: <375508@nixpkgs.nixlore.dev>
References: <375508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375508#issuecomment-2605710525
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Try raising the darwin sdk version, this might fix it.

Might fix what? Is the build failing somewhere? Builds for me on aarch64 darwin, ofborg hasn't completed yet from what I can see. Are you referring to fixing lune being broken on x86_64 darwin? I don't have a machine with that architecture so I can't test that.
