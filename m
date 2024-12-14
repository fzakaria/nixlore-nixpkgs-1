From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] treewide: String escape fixes
Date: Sat, 14 Dec 2024 18:31:03 +0000
Message-ID: <365186.r2504208545@nixpkgs.nixlore.dev>
In-Reply-To: <365186@nixpkgs.nixlore.dev>
References: <365186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365186#pullrequestreview-2504208545
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I was surprised at how few rebuilds there were, but after seeing that many of these were in update scripts, that makes sense.

It's somewhat hilarious seeing the tests for a nasty string get the nasty string wrong.

I agree with the Lix issue that warning in these cases is the right thing to do.

Reviewed-by: philiptaron <philiptaron@users.noreply.github.com>
