From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libsForQt5.qtwebkit
Date: Thu, 21 Mar 2024 18:42:22 +0000
Message-ID: <297646.c2013281613@nixpkgs.nixlore.dev>
In-Reply-To: <297646@nixpkgs.nixlore.dev>
References: <297646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297646#issuecomment-2013281613
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I want to use a tool called [pdftowrite](https://github.com/kosmospredanie/pdftowrite), which depends on wkhtmltopdf, which depends on qtwebkit. I opened kosmospredanie/pdftowrite#6 to ask the developer to drop the dependency on wkhtmltopdf, but I don't know whether they will ever respond. I may have to fork my own version of that tool if that is the case.
