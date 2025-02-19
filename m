From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: include no-broken-symlinks and nixLog in release notes
Date: Wed, 19 Feb 2025 15:25:56 +0000
Message-ID: <383217.c2668981728@nixpkgs.nixlore.dev>
In-Reply-To: <383217@nixpkgs.nixlore.dev>
References: <383217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383217#issuecomment-2668981728
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

is this causing the manual build to break?
https://github.com/NixOS/nixpkgs/actions/runs/13415617328/job/37475639181?pr=380680

```
RuntimeError: failed to render manual manual.md
error:
        failed to render manual manual.md

caused by:
        rendering release-notes/release-notes.md

caused by:
        rendering release-notes/rl-2505.section.md

caused by:
        rendering release-notes/../release-notes-nixpkgs/rl-2505.section.md

caused by:
bad local reference, id #no-broken-symlinks.sh not known
```

[edit] looks like https://github.com/NixOS/nixpkgs/pull/383298 fixes manual build
