From: "shriv" <shriv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quarto: 1.5.57 -> 1.6.30
Date: Wed, 13 Nov 2024 22:36:04 +0000
Message-ID: <349683.c2474962054@nixpkgs.nixlore.dev>
In-Reply-To: <349683@nixpkgs.nixlore.dev>
References: <349683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349683#issuecomment-2474962054
X-GitHub-Login: shriv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@detroyejr @b-rodrigues @tjni @emilazy 
I can get 1.6.30 to work well with pdf output where figures are generated with Python or an HTML with figures generated R. However, markdown figures are not scaling correctly. I created an [issue on `quarto-cli`](https://github.com/quarto-dev/quarto-cli/issues/11396) but I'm not sure where the problem is coming from! [I've created a reprex repo for what I'm seeing](https://github.com/shriv/quarto-1-6-30-pdf-reprex). 

I've got a temporary solution that renders the pdf correctly with `quarto 1.4.554`, `TexliveSmall` and `texlivePackages.latexmk` from `nixpkgs 24-05` instead of unstable but I'd really like to be able to use recent versions of quarto.  

Let me know if I can run any tests / checks to figure out what is going on! :-)
