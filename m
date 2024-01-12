From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] netexec: fix packaging
Date: Fri, 12 Jan 2024 18:37:34 +0000
Message-ID: <279879.c1889777502@nixpkgs.nixlore.dev>
In-Reply-To: <279879@nixpkgs.nixlore.dev>
References: <279879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279879#issuecomment-1889777502
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your testing and running nixpkgs-review likely were before and after the introduction of the pythonRuntimeDepsCheck, so the issue is real and needs to be addressed. Conveniently the recommendation to use `pythonRelaxDepsHook` was cut from the log.
