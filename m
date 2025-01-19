From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsecret: enable TPM support
Date: Sun, 19 Jan 2025 17:37:10 +0000
Message-ID: <375029.c2600955035@nixpkgs.nixlore.dev>
In-Reply-To: <375029@nixpkgs.nixlore.dev>
References: <375029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375029#issuecomment-2600955035
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I suggest to enable it by default on x86-64 considering the almost universal prevalence of TPMs on x86-64 desktop systems.

IMO that's a bit of a bold clame in general, and especially on Linux where we supposedly have an influx of disgruntled windows 10 users making the switch just because of that.
Will it fail gracefully - or at least, with a helpful error message - on systems that do not have TPM ?
