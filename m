From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.ms-vsliveshare.vsliveshare: 1.0.5900 -> 1.0.5918
Date: Fri, 05 Apr 2024 23:02:15 +0000
Message-ID: <301921.c2040742175@nixpkgs.nixlore.dev>
In-Reply-To: <301921@nixpkgs.nixlore.dev>
References: <301921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301921#issuecomment-2040742175
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think there's just the remaining question of whether this package is large/complex enough to deserve its own file, or if it's fine to leave among the rest of the simple packages. I'm not strongly for either of these, but if it's split out then I think we ought to make an effort to start moving other extensions to their own directories as well.

I agree there should exist a consistent rule on this.

So far, the reasoning I have been following is:

> Whenever an extension has patches (in files), extra parameters, has components, requires more files they are moved to a discrete directory.

As this extension requires extra parameters, I'm of the opinion this should be moved to a discrete repository.

In case you are interested in moving all extensions that match above rules to a discrete directory. Keep a single commit per extension. But group many extensions in a single PR. And I can review it.

And maybe a comment explaining this rule could be added to the file.
