From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unwritten style guides should be written
Date: Thu, 08 May 2025 00:42:12 +0000
Message-ID: <387072.c2860952420@nixpkgs.nixlore.dev>
In-Reply-To: <387072@nixpkgs.nixlore.dev>
References: <387072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387072#issuecomment-2860952420
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In https://github.com/NixOS/nixpkgs/pull/404507#issuecomment-2860908918 I suggested to an author to wrap their commit message. I assumed this is an official guidance to do so, and to stick to what is "standard" (50 for title, 72 for body, unless a good reason not to - like a long URL, a traceback, a long package name etc.) But I couldn't find anything in CONTRIBUTING.md document or elsewhere that would recommend this. So I found myself enforcing an unwritten rule.

Q1: Does such a rule even exist? Or is it just a tradition that we should not enforce in any way?
Q2: If it exists, then do we stick to 50/72 guideline or something else?
Q3: If it exists, then should I send a patch to CONTRIBUTING document to capture it?

Note: I don't think this is enforceable by linting because of the exceptions I listed.
