From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: mention nixf-tidy in contributing guide
Date: Sat, 10 Aug 2024 17:45:32 +0000
Message-ID: <332695.c2282223749@nixpkgs.nixlore.dev>
In-Reply-To: <332695@nixpkgs.nixlore.dev>
References: <332695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332695#issuecomment-2282223749
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, we didn't have a check before. Humans could give feedback on unused variables etc, and both authors and reviewer were free to dismiss it. This changes with a required CI check, which currently *must* be fixed by a contributor, making this a bigger toil than something that can be ignored.

Anyways, I think this is going a bit offtopic, and probably also isn't a productive use of our time.

If you only want to disable the check in a week, and not before, that's your call ;-)
The important part is it's easy to reintroduce it once the tooling and documentation issues for it have been addressed.
