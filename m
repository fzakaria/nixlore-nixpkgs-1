From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.ms-vsliveshare.vsliveshare: 1.0.5900 -> 1.0.5918
Date: Fri, 05 Apr 2024 21:08:38 +0000
Message-ID: <301921.c2040628217@nixpkgs.nixlore.dev>
In-Reply-To: <301921@nixpkgs.nixlore.dev>
References: <301921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301921#issuecomment-2040628217
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've split this out into a separate commit now.

It should be a discrete change as in it's own PR because it is a meta change of how *all* vscode extensions work.

Would be good if you kept this PR about the upgrade of package: `vscode-extensions.ms-vsliveshare.vsliveshare`

To avoid conflating issues. (As in a meta change. A package upgrade.)

It's two different discussions. I'm pretty sure that the hash change is welcomed. Just how this is being done (conflated) that is not ideal.

Then we can even discuss changing all sha256 to hash? Imagine that...
