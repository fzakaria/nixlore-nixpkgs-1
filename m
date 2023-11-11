From: "Silver-Golden" <Silver-Golden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Bitwarden directory connector: init
Date: Sat, 11 Nov 2023 06:44:32 +0000
Message-ID: <265783.c1806717214@nixpkgs.nixlore.dev>
In-Reply-To: <265783@nixpkgs.nixlore.dev>
References: <265783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265783#issuecomment-1806717214
X-GitHub-Login: Silver-Golden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good call.  
I'll see I can get time to do it today 

On November 11, 2023 6:30:10 AM GMT, Jeff Huffman ***@***.***> wrote:
>Took a shallow look over it and wanted to point out one issue: There's no `package` option, so anyone wishing to both use the module and alter the package is forced to resort to overlays. Mind adding one?
>
>-- 
>Reply to this email directly or view it on GitHub:
>https://github.com/NixOS/nixpkgs/pull/265783#issuecomment-1806714411
>You are receiving this because you authored the thread.
>
>Message ID: ***@***.***>
