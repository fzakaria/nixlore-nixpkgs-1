From: "arthsmn" <arthsmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nemu: init at 3.3.1
Date: Tue, 09 Apr 2024 17:49:21 +0000
Message-ID: <302407.c2045778128@nixpkgs.nixlore.dev>
In-Reply-To: <302407@nixpkgs.nixlore.dev>
References: <302407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302407#issuecomment-2045778128
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The diff looks good, but why is it failing to build?
> 
> I'm not exactly sure. We saw the same failure here: https://github.com/NixOS/nixpkgs/pull/302488
> 
> Also, the Darwin build fails. I do not have a MacOS nor a BSD machine at hand to prove that the builds work for these platforms, and I'd rather not test it with ofborg in my development-build cycle. Do you have strong opinions against marking this broken for Darwin and BSD for the time being?

No, for me it's fine.
