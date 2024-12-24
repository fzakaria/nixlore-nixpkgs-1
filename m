From: "CajuM" <CajuM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RFC: Slow dynamic linker resolution of shared libraries
Date: Tue, 24 Dec 2024 05:24:54 +0000
Message-ID: <367683.c2560670686@nixpkgs.nixlore.dev>
In-Reply-To: <367683@nixpkgs.nixlore.dev>
References: <367683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367683#issuecomment-2560670686
X-GitHub-Login: CajuM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for pinging me ! Have you read <#24844> already ? Le 23 décembre 2024 18:34:09 GMT+01:00, "Mihai-Drosi Câju" ***@***.***> a écrit :
> […](#)
> Pinging @layus and @Mic92 for comments. -- Reply to this email directly or view it on GitHub: [#367683 (comment)](https://github.com/NixOS/nixpkgs/issues/367683#issuecomment-2560075634) You are receiving this because you were mentioned. Message ID: ***@***.***>

I've just went through it. Sorry that I didn't check if this bug existed already. I got annoyed that Serpent OS used ldconfig and we didn't. I did not check if their implementation did anything innovative. But... knowing them, I guess it was a horrible hack.
