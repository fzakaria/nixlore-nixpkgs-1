From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cgterm: init at 1.7b2
Date: Fri, 22 Mar 2024 23:29:40 +0000
Message-ID: <298167.rc1536367885@nixpkgs.nixlore.dev>
In-Reply-To: <298167.rc1536280872@nixpkgs.nixlore.dev>
References: <298167@nixpkgs.nixlore.dev> <298167.rc1536280872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298167#discussion_r1536367885
X-GitHub-Login: MatthewCroughan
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

Thanks, not a license guru myself, so didn't know :+1:
