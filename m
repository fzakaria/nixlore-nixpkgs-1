From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: unoconvert/unoserver
Date: Sat, 01 Mar 2025 10:59:55 +0000
Message-ID: <386056.c2692143222@nixpkgs.nixlore.dev>
In-Reply-To: <386056@nixpkgs.nixlore.dev>
References: <386056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/386056#issuecomment-2692143222
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Today I learned that `libreoffice --headless --convert-to pdf ~/Documents/MyDocument.odf` exists. The only(?) downside is that it loads libreoffice in memory for each document. So for mass-converting documents it's rather slow. (But for my use case it doesn't matter.)
