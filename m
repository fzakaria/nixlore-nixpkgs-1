From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sqlelf: init at 0.3
Date: Mon, 01 Jan 2024 22:12:53 +0000
Message-ID: <278142.c1873501290@nixpkgs.nixlore.dev>
In-Reply-To: <278142@nixpkgs.nixlore.dev>
References: <278142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278142#issuecomment-1873501290
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is an example code, indeed a typical tutorial, with a clear intention of teaching.
> Such comments in tutorial code are not meant to be replicated on production code.

Grouping dependencies with comments like that help me do a well-structured review, because the structure resembles what python packages look like. That is why the documentation for Python packages is like that, and I very much want to keep it that way.

> Comments in production code have another different purpose, namely to provide useful info about the code that is not obvious by a mere reading.

I agree these comments serve different purposes. Please don't deny me the purpose I see in these comments.

> On the other hand, your next suggestion of using with python3Packages will obviate this.

My rejection of your review stems from my knowledge and role in Python packaging. After taking a closer look, I told the author that using `buildPythonApplication` was the builder to be used, which follows a slightly different structure and uses `python3Packages` for cross compilation reasons.

---

I would like you to refrain from issuing stylistic reviews and leave this to the outcome of [RFC 166](https://github.com/NixOS/rfcs/pull/166).
