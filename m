From: "ilya-epifanov" <ilya-epifanov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidiaPackages.production: 550.142 -> 570.124.04
Date: Fri, 07 Mar 2025 11:45:19 +0000
Message-ID: <385604.c2706246390@nixpkgs.nixlore.dev>
In-Reply-To: <385604@nixpkgs.nixlore.dev>
References: <385604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385604#issuecomment-2706246390
X-GitHub-Login: ilya-epifanov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

in my case, setting sessionVariables.__GLX_VENDOR_LIBRARY_NAME = "nvidia" was causing SIGSEGV with 570 (not with 565 though)
