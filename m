From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cgterm: init at 1.7b2
Date: Fri, 22 Mar 2024 22:31:18 +0000
Message-ID: <298167.rc1536280872@nixpkgs.nixlore.dev>
In-Reply-To: <298167.patch.2ee752e3f777@nixpkgs.nixlore.dev>
References: <298167@nixpkgs.nixlore.dev> <298167.patch.2ee752e3f777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298167#discussion_r1536280872
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cg/cgterm/package.nix b/pkgs/by-name/cg/cgterm/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  makeFlags = [ "PREFIX=$(out)" ];
> +
> +  meta = with lib; {
> +    description = "C/G telnet client for C64 BBS's";
> +    homepage = "https://github.com/MagerValp/CGTerm";
> +    license =  {
> +      fullName  = "CGTerm";
> +      url = "github.com/MagerValp/CGTerm/blob/01e35d64c29bccee52211b0afc66035a10e4792a/cgterm.txt";

The license included in the link is just the regular [BSD-2-Clause](https://spdx.org/licenses/BSD-2-Clause.html).
