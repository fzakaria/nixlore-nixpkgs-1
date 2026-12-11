From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freshrss: 1.30.2 -> 1.31.0
Date: Fri, 11 Dec 2026 22:24:10 +0000
Message-ID: <577082.c7636895589@nixpkgs.nixlore.dev>
In-Reply-To: <577082@nixpkgs.nixlore.dev>
References: <577082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577082#issuecomment-7636895589
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > That was a pain to figure out, the CLI now enforces the [password requirements](https://github.com/FreshRSS/FreshRSS/blob/1.31.0/app/Models/FormAuth.php#L5-L23) (now in 1.31) but doesn't log out why it failed just that it failed. The code has a lovely [TODO](https://github.com/FreshRSS/FreshRSS/blob/1.31.0/cli/create-user.php#L88-L91) to someday tell you why it failed.
> 
> I was hit by this when I upgraded to NixOS 26.11, because my password was longer than the newly imposted 72 character limit. Not great UX!

Ugh sorry you hit that too at least we can commiserate.
