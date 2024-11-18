From: "HannesGitH" <HannesGitH@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neohtop: init at 1.1.1
Date: Mon, 18 Nov 2024 15:30:01 +0000
Message-ID: <356826.c2483382838@nixpkgs.nixlore.dev>
In-Reply-To: <356826@nixpkgs.nixlore.dev>
References: <356826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356826#issuecomment-2483382838
X-GitHub-Login: HannesGitH
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NixOS/nix-formatting the formatting check fails if formatted with  
`nix run '.#nixfmt' 'pkgs/by-name/ne/neohtop/package.nix'` 
but then recommands using exactly that to format, but it actually requires 
`nix run '.#nixfmt-rfc-style' 'pkgs/by-name/ne/neohtop/package.nix'`
