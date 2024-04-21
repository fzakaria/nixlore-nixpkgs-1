From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `nixosOptionsDoc.optionsMarkdown`: init, with anchors
Date: Sun, 21 Apr 2024 22:15:41 +0000
Message-ID: <300309.c2068220833@nixpkgs.nixlore.dev>
In-Reply-To: <300309@nixpkgs.nixlore.dev>
References: <300309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300309#issuecomment-2068220833
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  it would make sense to have a function that encapsulates commonmark-plus-extensions in some way.

I agree, but I couldn't find a good place to put that function. For that I blame the structure of `nixosOptionsDoc`.
I'd like to replace it by a "normal" library that doesn't put an arbitrary set of parameters into the closure of an attrset.
While originally i was hoping to make a quick prototype of that, I ended up in rabbit hole https://github.com/NixOS/nixpkgs/pull/305847.
