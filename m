From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frida-python: support aarch64-{darwin,linux}, x86_64-darwin
Date: Wed, 26 Feb 2025 04:50:46 +0000
Message-ID: <371232.c2683888803@nixpkgs.nixlore.dev>
In-Reply-To: <371232@nixpkgs.nixlore.dev>
References: <371232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371232#issuecomment-2683888803
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I know, `frida-python` was previously built from source, but #362462 changed it to the current approach because upstream modifications made the original build process no longer applicable and rebuilding became complex
