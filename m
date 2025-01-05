From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clisp: disable PIE hardening
Date: Sun, 05 Jan 2025 19:39:05 +0000
Message-ID: <371118.c2571730251@nixpkgs.nixlore.dev>
In-Reply-To: <371118@nixpkgs.nixlore.dev>
References: <371118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371118#issuecomment-2571730251
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Very interesting, I didn't know about strictDeps. Can you help point me at the exact explanation for the requirement of bash in buildInputs in that PR? I think I'm missing the point. What is bash doing at "runtime"?
