From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: whisper-cpp: segfault on initializing (any?) backend due to no backends being present
Date: Thu, 22 May 2025 09:54:56 +0000
Message-ID: <409684.c2900611287@nixpkgs.nixlore.dev>
In-Reply-To: <409684@nixpkgs.nixlore.dev>
References: <409684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409684#issuecomment-2900611287
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On second thought, bisection revealed 0011bf7da930a3392387fc45c5dda7337104171d as the bad commit. Bisecting upstream to find the culprit.
