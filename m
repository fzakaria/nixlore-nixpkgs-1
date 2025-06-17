From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] garage_2: init at 2.0.0, move tests to runTest
Date: Tue, 17 Jun 2025 15:13:52 +0000
Message-ID: <417549.c2980778423@nixpkgs.nixlore.dev>
In-Reply-To: <417549@nixpkgs.nixlore.dev>
References: <417549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417549#issuecomment-2980778423
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ups, i see i'm a bit too late. :sweat_smile:

My proposal woud've been to mark the 0.x revisions as EoL now:

https://github.com/herbetom/nixpkgs/commit/4eaecae8e0747cb3f401dc845eb4a7d41c199abb

And v2 requires a few changes to make the garge test work:
https://github.com/herbetom/nixpkgs/commit/b3ced65efc65527495d6ec3e014724fbd7f0bf17
