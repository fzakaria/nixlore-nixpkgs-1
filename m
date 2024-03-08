From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ytdownloader: init at 3.17.3
Date: Fri, 08 Mar 2024 13:58:43 +0000
Message-ID: <294059.c1985743523@nixpkgs.nixlore.dev>
In-Reply-To: <294059@nixpkgs.nixlore.dev>
References: <294059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294059#issuecomment-1985743523
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Ok so it seems the offending line is `const fullYtdlpBinIsPresent = !!localStorage.getItem("fullYtdlpBinPresent");`
> > Simply patch that to true and it will never try to download yt-dlp
> 
> Much appreciated! Have patched that variable to true. Am unable to test it as it doesn't try to update on my system anyway. Hopefully that stops any updates. Many thanks!

works now, thx
