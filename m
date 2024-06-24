From: "theobori" <theobori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] supermariowar: init at 2.0-unstable-2024-06-22
Date: Mon, 24 Jun 2024 20:44:23 +0000
Message-ID: <321668.c2187371618@nixpkgs.nixlore.dev>
In-Reply-To: <321668@nixpkgs.nixlore.dev>
References: <321668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321668#issuecomment-2187371618
X-GitHub-Login: theobori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Is there a reason we're not using https://github.com/mmatyas/supermariowar/tree/v2.0-beta.1.1 or the master branch?
> > 
> > 
> > I used the commit associated with the `continuous` tag because I was 100% sure it worked, but in fact we could use a more recent commit, like the latest commit on `master`, there's also a `2023` tag.
> 
> I think we should use either the latest commit that works or the latest stable tag

Yes, let me try to make work the latest commit (`e646679c119a3b6c93c48e505564e8d24441fe4e`) and I make a new commit there.
