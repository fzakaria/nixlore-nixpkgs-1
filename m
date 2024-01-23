From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] cc-wrapper: add `trivialautovarinit` hardening flag support
Date: Tue, 23 Jan 2024 02:55:30 +0000
Message-ID: <282638.r1837776307@nixpkgs.nixlore.dev>
In-Reply-To: <282638@nixpkgs.nixlore.dev>
References: <282638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282638#pullrequestreview-1837776307
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thank you for the amazing thread, I spent quite a time reading it, it was very interesting.

If we have documentation on hardening flags, my only demand is to document this and make an important note of the caveat that is uninitialized memory initialization, i.e. very slow on certain type of programs, e.g. systemd.

Diff LGTM; untested.

Reviewed-by: RaitoBezarius <RaitoBezarius@users.noreply.github.com>
