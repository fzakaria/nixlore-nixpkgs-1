From: "Thiago-Assis-T" <Thiago-Assis-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: statusnotifier-systray-gtk4
Date: Tue, 13 Aug 2024 05:43:08 +0000
Message-ID: <334000.c2285381296@nixpkgs.nixlore.dev>
In-Reply-To: <334000@nixpkgs.nixlore.dev>
References: <334000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334000#issuecomment-2285381296
X-GitHub-Login: Thiago-Assis-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently, this looks like a problem with nixos and the limits.h header file

I have added the package and the patch and they worked fine on my machine. Since I don't know how to make a pr, i'll wait for this to be added. but the systray is working.
