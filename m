From: "adfaure" <adfaure@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] Nixos render docs split pages
Date: Tue, 20 May 2025 20:33:14 +0000
Message-ID: <409083.c2895762760@nixpkgs.nixlore.dev>
In-Reply-To: <409083@nixpkgs.nixlore.dev>
References: <409083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409083#issuecomment-2895762760
X-GitHub-Login: adfaure
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your comment, I am glad to see that it already generates some interest.

Please, note that is a WIP and it needs a lot of cleaning.

> Yes! I hope this reduces the kinda painful loading times (even if locally stored), because especially for beginners this is really irritating. (I assume nixpkgs contributors just read from the md files in the tree locally?)
> 
> Also maybe useful for ones testing:
> 
>     * Not all tests I don't think have yet been rewritten to match the new expected output. That will come with time of course. You should go into `pkgs/by-name/ni/nixos-render-docs/package.nix` and set `doCheck = false;` for now. Or maybe change `buildArgs` in `nixos/doc/manual/shell.nix`.

- Thanks for the tip, I completely forgot the `doCheck`, I ended up commenting the hook :sweat_smile: .

>     * When testing `/` endpoint doesn't work, you should use `http://127.0.0.1:8080/share/doc/nixos/`.

- devmode should handle this, though.

> All in all, while flipping through the docs. I think functionally this PR is already in a reasonably usable state, could use some polishing though (all of a sudden a lot of spacing is added in header and footer)


The site is indeed browsable, but redirection doesn't work yet, that’s the next step.

[edit:: to-do list moved to the PR details]

> I see you've been busy with this for over 16 weeks. Props to you! Keep it up.

Small disclaimer: I only started working on this a few weeks ago. The original work mentioned in the [pad](https://pad.lassul.us/0eeXPwI9Si2fW1Y0C3a9lg#) was done by @getpsyched.
