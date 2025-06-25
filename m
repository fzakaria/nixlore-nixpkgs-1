From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] electron_34-bin: mark as insecure because it's EOL; electron-source.electron_34: remove as it's EOL
Date: Wed, 25 Jun 2025 15:10:25 +0000
Message-ID: <419903.c3005149319@nixpkgs.nixlore.dev>
In-Reply-To: <419903@nixpkgs.nixlore.dev>
References: <419903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419903#issuecomment-3005149319
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re bitwarden-desktop: the next release will use Electron 36; we could backport it (from https://github.com/bitwarden/clients/pull/14725) in the meantime. However, I likely won’t be able to do that for another day or two, if someone wants to build and test in the meantime, feel free.
