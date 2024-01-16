From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: necessity of `meta.mainProgram`
Date: Tue, 16 Jan 2024 09:48:29 +0000
Message-ID: <281276.c1893397934@nixpkgs.nixlore.dev>
In-Reply-To: <281276@nixpkgs.nixlore.dev>
References: <281276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281276#issuecomment-1893397934
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



> For any package that exposes a "main" binary.
> 
> In this case, even a package like xterm (which is a top-level attribute in Nixpkgs called xterm), would also be
> required to set meta.mainProgram = "xterm".

this is correct
