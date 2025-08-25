From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib/types.nix: implement getSubOptions for either
Date: Mon, 25 Aug 2025 03:06:13 +0000
Message-ID: <422272.c3218684269@nixpkgs.nixlore.dev>
In-Reply-To: <422272@nixpkgs.nixlore.dev>
References: <422272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422272#issuecomment-3218684269
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I certainly can split this up, though the non-`lib` changes here are all fairly meaningless without the `lib` changes, as those documentations simply aren't rendered without the `lib` changes. So there's no problem with "blocking" those changes on the `lib` changes.

If I split this up, would it be better to do one PR for all the non-`lib` stuff, or a separate PR for each module (e.g. turning each commit into its own PR)?
