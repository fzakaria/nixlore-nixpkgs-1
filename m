From: "amadaluzia" <amadaluzia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xonsh: adding custom patches causes collision
Date: Sat, 18 Jan 2025 20:38:49 +0000
Message-ID: <374841.c2599868895@nixpkgs.nixlore.dev>
In-Reply-To: <374841@nixpkgs.nixlore.dev>
References: <374841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374841#issuecomment-2599868895
X-GitHub-Login: amadaluzia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Infinite recursion, `python3.override` is the cause I think.

Another idea I had is abusing `python3.withPackages` but I'm doing something else right now.
