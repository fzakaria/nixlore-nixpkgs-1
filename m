From: "crabdancing" <crabdancing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unl0kr for ZFS encryption
Date: Thu, 13 Jun 2024 17:04:12 +0000
Message-ID: <319449.c2166302512@nixpkgs.nixlore.dev>
In-Reply-To: <319449@nixpkgs.nixlore.dev>
References: <319449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319449#issuecomment-2166302512
X-GitHub-Login: crabdancing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, whoops. Sorry about that :)

You were, in fact, on the `git blame` for relevant code lines in `unl0kr.nix`, so it wasn't random. Actually, the template itself seems to suggest the policy of using `git blame` for this purpose!

```
Please @ people who are in the `meta.maintainers` list of the offending package or module.
If in doubt, check `git blame` for whoever last touched something.
```

This is in the context of bug reports, but there isn't a template for feature requests, so I just did my best to guess what the right thing to do would be here.

I didn't know about `CODEOWNERS` though. Perhaps the comment should be edited to include that in the same template.

I was entirely riding on the `maintainers` expression -- and since this isn't a package, but is instead a module for configuring said package, I'm not really sure who else to contact in situations like that. So CODEOWNERS is useful info! It looks like I would either contact raitobezarius for ZFS/boot stuff, or someone else?
