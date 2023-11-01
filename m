From: "BruceBoterf" <BruceBoterf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Logseq window turns blank after launch
Date: Wed, 01 Nov 2023 20:09:59 +0000
Message-ID: <264531.c1789601689@nixpkgs.nixlore.dev>
In-Reply-To: <264531@nixpkgs.nixlore.dev>
References: <264531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264531#issuecomment-1789601689
X-GitHub-Login: BruceBoterf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Okay, I will see what else I can do. Making a pr soon!

Cool, I think these other issues could possibly go away if we compiled with node 114.. I think the database sqlite isn't starting, and probably isn't creating that file under search creating the other issues. I created the file local under search and just removed the search directory completely, same issue.
