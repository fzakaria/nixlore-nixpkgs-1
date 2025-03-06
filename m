From: "Emin017" <Emin017@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mill: 0.12.5 -> 0.12.8
Date: Thu, 06 Mar 2025 13:09:09 +0000
Message-ID: <386321.c2703808342@nixpkgs.nixlore.dev>
In-Reply-To: <386321@nixpkgs.nixlore.dev>
References: <386321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386321#issuecomment-2703808342
X-GitHub-Login: Emin017
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Build fails (for vyxal)
> 
> ```
> trying https://repo1.maven.org/maven2/com/lihaoyi/mill-dist/0.11.12/mill-dist-0.11.12-assembly.jar
> curl: (22) The requested URL returned error: 404
> ```

It is because in previous versions, the package name provided in the maven repository was [mill-dist-0.11.12.jar](https://repo1.maven.org/maven2/com/lihaoyi/mill-dist/0.11.12/mill-dist-0.11.12.jar). I'll try to fix this.
