From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdfmixtool: fix build
Date: Sat, 03 Feb 2024 16:43:20 +0000
Message-ID: <285893.c1925388945@nixpkgs.nixlore.dev>
In-Reply-To: <285893@nixpkgs.nixlore.dev>
References: <285893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285893#issuecomment-1925388945
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Should we add pdfmixtool to imagemagick's `passthru.tests`?
> 
> Hard to say for me, as I don't know pdfmixtool. Is it more important than any other reverse dependency to ImageMagick?

It's not very important. The question is whether pdfmixtool will break again in the future but I guess any other reverse dependency is just as likely to break.
