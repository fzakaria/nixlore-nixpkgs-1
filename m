From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clisp: disable PIE hardening
Date: Sun, 05 Jan 2025 19:41:37 +0000
Message-ID: <371118.c2571730838@nixpkgs.nixlore.dev>
In-Reply-To: <371118@nixpkgs.nixlore.dev>
References: <371118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371118#issuecomment-2571730838
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh I think I understand: clisp-link uses bash? I'm very unfamiliar with cross compiling but since clisp-link runs on postInstall wouldn't that mean we need it in nativeBuildInputs, not buildInputs?
