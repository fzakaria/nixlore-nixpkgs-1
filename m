From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] util-linux: add cryptsetup support
Date: Sun, 02 Mar 2025 02:39:21 +0000
Message-ID: <386257.c2692524131@nixpkgs.nixlore.dev>
In-Reply-To: <386257@nixpkgs.nixlore.dev>
References: <386257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386257#issuecomment-2692524131
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The dlopen option for cryptsetup requires cryptsetup in the nativeBuildInputs, but not the buildInputs. Made it work, and provided an example.

Still not sure I'd like to enable by default considering the setuid.
