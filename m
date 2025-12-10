From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pmp-library: init at 3.0.0
Date: Wed, 10 Dec 2025 21:51:39 +0000
Message-ID: <405747.c3639109267@nixpkgs.nixlore.dev>
In-Reply-To: <405747@nixpkgs.nixlore.dev>
References: <405747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405747#issuecomment-3639109267
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yzx9 

Darwin support is not required for a package to be included (though `broken` meta attribute should be added if the package supports darwin builds but our derivation doesn't succeed). One thing that is concerning is that this library doesn't have any dependents in tree, which would make it a leaf package with no clear userbase. 

I think this PR should be retired for the time being until a package arrives in-tree that uses this library. There hasn't been a new upstream release in 2 years as well.  


The licensing issue isn't a dealbreaker since the disclaimer listed doesn't add any additional clauses to the MIT license since all liability is voided anyway. So it has nothing to do with that thankfully (though it is still very annoying).
