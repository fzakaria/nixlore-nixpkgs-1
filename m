From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc15: update patches for 15 version
Date: Tue, 27 May 2025 08:13:06 +0000
Message-ID: <411025.c2911595763@nixpkgs.nixlore.dev>
In-Reply-To: <411025@nixpkgs.nixlore.dev>
References: <411025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411025#issuecomment-2911595763
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gcc15 on aarch64-darwin still fails to build (on both ofBorg and my local test).  No idea about x86_64-darwin.

So maybe we could merge just [those four lines](https://github.com/NixOS/nixpkgs/pull/411025/files#diff-1a58d394017c92ae876230edd47cc3e8e90b9d876aee470718b5539c389a4fdbR72) for now and leave darwin as a draft PR until it works?
