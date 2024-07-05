From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cherry-picks check is generally incorrect
Date: Fri, 05 Jul 2024 22:14:42 +0000
Message-ID: <324889.c2211464688@nixpkgs.nixlore.dev>
In-Reply-To: <324889@nixpkgs.nixlore.dev>
References: <324889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324889#issuecomment-2211464688
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Every manual backport is _not_ going to fail

Fine, I should have more carefully repeated "every manual backport _that requires manual resolution of merge conflicts_ is going to fail".

Look, I'm not here to argue, I barely even create issues in this repo, compared to how many other people's issues I respond to and send PRs for. The only reason I created this issue was because I believe such an issue warrants getting feedback, and I tagged you in case you are already working on some similar topic.

If you want to respond to an issue report with _did you read the message_ and then project an accusation of antagonism, and you're not interested in actually resolving the issue, feel free to keep that to reddit.

> Any "semantic diff" tool would have to understand not only nix, but also json, yaml, toml, markdown, xml, bash, and untold other formats we have in our source tree.

Yes, tree-sitter exists, and for diff tools specifically I know of difftastic. I've no idea if it's scriptable but surely that's a much better false-positive rate than what we have now.
