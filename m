From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci/request-reviews: request codeowners from parent folders
Date: Sat, 24 May 2025 10:44:05 +0000
Message-ID: <373527.c2906765850@nixpkgs.nixlore.dev>
In-Reply-To: <373527@nixpkgs.nixlore.dev>
References: <373527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373527#issuecomment-2906765850
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I recently worked with nushell a bit more and I'm tempted to try rewriting this script in nushell. It's much nicer to work with structured data in nushell, this should make the code much easier to maintain.
> 
> Ah more GHA native way do this would be to use `actions/github-script`, which I worked with in #410430. Should probably make this script a lot less complex than the bash variant...

I also have the feeling that people are more likely to know javascript than nushell and there is more learning material around.
