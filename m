From: "rcmlz" <rcmlz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filius: init at 2.6.1
Date: Wed, 10 Jul 2024 16:34:40 +0000
Message-ID: <326102.c2220981880@nixpkgs.nixlore.dev>
In-Reply-To: <326102@nixpkgs.nixlore.dev>
References: <326102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326102#issuecomment-2220981880
X-GitHub-Login: rcmlz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i think we don't need
> 
>     * `/java/Filius.exe`
> 
>     * `/java/Filius.command`
> 
>     * `/java/filius.sh`
> 
>     * `/java/Readme.md`
> 
>     * `/java/Einfuehrung_Filius.*`
> 
>     * `/java/Introduction_Filius.*`
>       …in the output unless these are used within the program. Not sure about the license files.

Do you think that saving 5MB of disk space is worth the effort to cherry pick files from the .zip archive? In case folder names change, that has to be maintained. The current approach of "putting everything into $out/share/java/" is less sensitive to changes by upstream.
