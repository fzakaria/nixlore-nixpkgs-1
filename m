From: "MrSom3body" <MrSom3body@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ente-auth: fix build failure because of wrong icon path
Date: Fri, 01 Nov 2024 11:58:35 +0000
Message-ID: <352749.c2451759140@nixpkgs.nixlore.dev>
In-Reply-To: <352749@nixpkgs.nixlore.dev>
References: <352749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352749#issuecomment-2451759140
X-GitHub-Login: MrSom3body
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for your contribution!
> 
> @MrSom3body can you share more details about what are you trying to fix? This package builds for me on master, but I get this error with your change:
> 
> ```
> install: cannot stat '/nix/store/dxgqlaxsjydgxshh29f0qsz7jszlkdgs-ente-auth-4.0.2/app/ente-auth/data/flutter_assets/assets/icons/auth-icon.png': No such file or directory
> ```
> 
> To test the build yourself, you can run `nix-build -A ente-auth` from the root of your fork of nixpkgs.

Huh, that's weird, I get the same error message if I do not have the change. Here's my [log](https://gist.github.com/MrSom3body/76f799b736df35d285149d048192823b).

Going into the directory that it build, I can see the following directory structure:
![2024-11-01T12:59:46,740490739+01:00](https://github.com/user-attachments/assets/574e0661-c2c2-434c-902e-1ffcca80a39e)
