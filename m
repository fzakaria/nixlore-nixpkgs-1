From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jenkins: 2.440.3 -> 2.452.2
Date: Fri, 21 Jun 2024 22:30:53 +0000
Message-ID: <312869.c2183543635@nixpkgs.nixlore.dev>
In-Reply-To: <312869@nixpkgs.nixlore.dev>
References: <312869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312869#issuecomment-2183543635
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I had a look at the upstream changelog
> 
> > Add specific temporary files to the Debian package for better support of Unix domain sockets. Require Debian 10 and Ubuntu 20.04 as the minimum supported versions for Debian packages.
> 
> Is this something that affects us or should be addressed? I can see that we're not using the debian packaging, but maybe there are changes that has been made to the software to enhance this functionality?

https://github.com/jenkinsci/packaging/pull/442/files#diff-18a42665bb32504e6f3f59be30aafea6ce1a2a41e020407405a99ce82515d45d
But debian didn't have the tmpfile since nov 2023 so let's merge this and do it in a separate PR
