From: "Lillecarl" <Lillecarl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] aws2cli: fix urllib3 build
Date: Tue, 21 Nov 2023 08:09:23 +0000
Message-ID: <268590.c1820421759@nixpkgs.nixlore.dev>
In-Reply-To: <268590@nixpkgs.nixlore.dev>
References: <268590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268590#issuecomment-1820421759
X-GitHub-Login: Lillecarl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andrevmatos I don't see you requested as a reviewer, but if you'd like me to change something I'm open for discussion.

If your goal is getting the right version name in the store I'd prefer adding a variable in the let scope and inherit over introducing recursion.
