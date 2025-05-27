From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc15: update patches for 15 version
Date: Tue, 27 May 2025 21:25:16 +0000
Message-ID: <411025.c2914095536@nixpkgs.nixlore.dev>
In-Reply-To: <411025@nixpkgs.nixlore.dev>
References: <411025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411025#issuecomment-2914095536
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> gcc15 on aarch64-darwin still fails to build (on both ofBorg and my local test). No idea about x86_64-darwin.

Ugh, I'll need a `darwin` box (or a darwin team) to look in more detail :(

> So maybe we could merge just [those four lines](https://github.com/NixOS/nixpkgs/pull/411025/files#diff-1a58d394017c92ae876230edd47cc3e8e90b9d876aee470718b5539c389a4fdbR72) for now and leave darwin as a draft PR until it works?

Sounds good. Moved 4 lines out to a separate PR: https://github.com/NixOS/nixpkgs/pull/411542
