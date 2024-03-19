From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rename lib.attrsets.recursiveUpdate to mergeAttrsRecursive and rename lib.trivial.mergeAttrs to lib.attrsets.mergeAttrs
Date: Tue, 19 Mar 2024 22:05:44 +0000
Message-ID: <297264.c2008219002@nixpkgs.nixlore.dev>
In-Reply-To: <297264@nixpkgs.nixlore.dev>
References: <297264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297264#issuecomment-2008219002
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`mergeAttrs` is badly named, it should have update in the name, since it's literally the update operator (`//`). It's not a "merge", either, as attributes from the second arg are (silently) preferred.

I'm against renaming `recursiveUpdate`, for the same reason.
