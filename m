From: "jcdickinson" <jcdickinson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam fails to launch
Date: Sun, 26 Nov 2023 22:08:03 +0000
Message-ID: <266260.c1826910794@nixpkgs.nixlore.dev>
In-Reply-To: <266260@nixpkgs.nixlore.dev>
References: <266260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266260#issuecomment-1826910794
X-GitHub-Login: jcdickinson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`mesa_git` (as well as the cachyos kernel) seems to be working: https://github.com/chaotic-cx/nyx

I also needed to switch to `nixpkgs-unstable`, else my driver (AMD) fails to load due to a glibc mismatch.
