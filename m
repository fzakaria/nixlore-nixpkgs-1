From: "Whovian9369" <Whovian9369@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: jiten
Date: Sat, 02 Dec 2023 10:40:57 +0000
Message-ID: <271600.c1837116475@nixpkgs.nixlore.dev>
In-Reply-To: <271600@nixpkgs.nixlore.dev>
References: <271600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271600#issuecomment-1837116475
X-GitHub-Login: Whovian9369
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My personal hunch is that it likely has to do with Flask updating past v2.3.2, as [the changelog entry for 2.3.2](https://flask.palletsprojects.com/en/2.3.x/changes/#version-2-3-2) mentions:
> Set `Vary: Cookie` header when the session is accessed, modified, or refreshed.

Though I didn't expect it to succeed, I replicated the error with Flask 2.3.2. Going to see if I can get Flask 2.3.1 working, and tested with `jiten` as well.
Edit: Didn't get it working with 2.3.1 either and with seemingly the same error, huh.
