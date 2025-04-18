From: "danielbarter" <danielbarter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cross git
Date: Fri, 18 Apr 2025 18:15:01 +0000
Message-ID: <396701.c2815963488@nixpkgs.nixlore.dev>
In-Reply-To: <396701@nixpkgs.nixlore.dev>
References: <396701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/396701#issuecomment-2815963488
X-GitHub-Login: danielbarter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problematic file is `Documentation/git.xml`. It looks quite different when comparing the native build to the cross build. So seems like something is going wrong when those xml files are generated in the cross build.
