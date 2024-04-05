From: "deviant" <deviant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.ms-vsliveshare.vsliveshare: 1.0.5900 -> 1.0.5918
Date: Fri, 05 Apr 2024 23:21:24 +0000
Message-ID: <301921.c2040757770@nixpkgs.nixlore.dev>
In-Reply-To: <301921@nixpkgs.nixlore.dev>
References: <301921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301921#issuecomment-2040757770
X-GitHub-Login: deviant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I agree there should exist a consistent rule on this.
> 
> So far, the reasoning I have been following is:
> 
> > Whenever an extension has patches (in files), extra parameters, has components, requires more files they are moved to a discrete directory.
> 
> As this extension requires extra parameters, I'm of the opinion this should be moved to a discrete repository.

Alright, that's fair enough. I've moved it back to its previous position.

> In case you are interested in moving all extensions that match above rules to a discrete directory. Keep a single commit per extension. But group many extensions in a single PR. And I can review it.
> 
> And maybe a comment explaining this rule could be added to the file.

I'd much prefer if this comment existed already, although I'm not going to embark on this refactoring presently.
