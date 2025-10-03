From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] glibc: 2.40-66 -> 2.42-47
Date: Fri, 03 Oct 2025 11:03:16 +0000
Message-ID: <379542.c3365272259@nixpkgs.nixlore.dev>
In-Reply-To: <379542@nixpkgs.nixlore.dev>
References: <379542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379542#issuecomment-3365272259
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As mentioned in the staging channel before: this should not go into 25.11. glibc backports stuff to a bunch of old branches, so that's not a concern. I mostly don't want to submit this last-minute into new stable because of the dlopen() changes re. executable stack marking from 2.41. If it were up to me, I'd like to merge rather soon after staging is free for 26.05.

cc @NixOS/nixos-release-managers jfyi
