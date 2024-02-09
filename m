From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quarto: 1.3.450 -> 1.4.550
Date: Fri, 09 Feb 2024 11:10:37 +0000
Message-ID: <263108.c1935730290@nixpkgs.nixlore.dev>
In-Reply-To: <263108@nixpkgs.nixlore.dev>
References: <263108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263108#issuecomment-1935730290
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is the patch file really necessary? The `/bin/quarto` script is using `QUARTO_DENO` env var if existent, so we could just modify the wrapper:
> 
> ```
>     wrapProgram $out/bin/quarto \
>       --prefix QUARTO_DENO : ${deno}/bin/deno \
>       --prefix QUARTO_PANDOC : ${pandoc}/bin/pandoc \
>       ...
> ```

Hi, I don’t have strong opinions on this. I’ll let @minijackson @camillemndn and @MrTarantoga decide if we should get rid of the patch?
