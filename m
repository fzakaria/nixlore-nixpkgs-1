From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tectonic, biber-for-tectonic: wrap tectonic with biber-2.17, fix #88067
Date: Thu, 14 Dec 2023 15:34:19 +0000
Message-ID: <273740.c1856069460@nixpkgs.nixlore.dev>
In-Reply-To: <273740@nixpkgs.nixlore.dev>
References: <273740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273740#issuecomment-1856069460
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is currently [this upstream issue](https://github.com/tectonic-typesetting/tectonic/issues/1002) which prevents us to consistently override `web-bundle` for all cli interface. Currently, the default web bundle is hardcoded.

I am experimenting with patching tectonic to pin the hardcoded bundle; maybe that's too much? In any case, I haven't finished, but I will report back what I find.

**Update:** check out https://github.com/bryango/nixpkgs/compare/master...biber-versions-ng for a proof of concept. Works fine for me but not sure about maintainability...

**Update:** I have submitted a PR upstream https://github.com/tectonic-typesetting/tectonic/pull/1131 such that we can reliably pin the web bundle at build time.
