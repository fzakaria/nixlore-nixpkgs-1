From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildNpmPackage: make nodejs overridable
Date: Thu, 09 Nov 2023 08:54:29 +0000
Message-ID: <265171.c1803401438@nixpkgs.nixlore.dev>
In-Reply-To: <265171@nixpkgs.nixlore.dev>
References: <265171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265171#issuecomment-1803401438
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lilyinstarlight thank you for the comment!
I've made the change, let me know if the wording works.

I've checked and there are like 4 overrides of nodejs in nixpkgs, I'm happy to do this in a follow up PR if this helps.

My next PR if that works for everyone will be to add npmDeps as an argument as well. When building several packages off a workspace, it would speed up builds and reduce space usage to not have to build multiple dependencies version.

let me know if anything of course.
