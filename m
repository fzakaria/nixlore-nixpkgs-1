From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [Tracking] AMD GPUs and NixOS - 'Cannot find target for triple amdgcn-- Unable to find target for this triple (no targets are registered)'.
Date: Sun, 22 Sep 2024 21:14:28 +0000
Message-ID: <343806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343806
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I've been experiencing a bug with my AMD iGPU (780M), but it appears this is a bug affecting more than a few NixOS users.

For me, it affects 1Password, and `dwl`. I'm also having issues with Steam crashing when the web component loads. I am curious if this is related, but I am certain 1Password and `dwl` are affected by the `amdgcn` triple error.

This issue, therefore, will act as a tracking issue.

Below is a list of issues I've found with the characteristic signature error:

#343580
#340196
#339520

There has been talk of a possible Mesa bug causing this.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/343806
