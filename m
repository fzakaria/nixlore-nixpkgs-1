From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Proposal: move tooling that's used within nixos and nixpkgs in-tree
Date: Thu, 25 Apr 2024 09:06:58 +0000
Message-ID: <306721.c2076717981@nixpkgs.nixlore.dev>
In-Reply-To: <306721@nixpkgs.nixlore.dev>
References: <306721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306721#issuecomment-2076717981
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I am worried about is that one needs to compromise on CI. For nix-update we need to impurely fetch stuff from the internet and I would like to keep doing this as mocking is very hard to do reliable. Also all the usual other CI checks such as treefmt/mypy and so on. Also issues related to these tools would get very easily drowned by all the other issues with have in nixpkgs already, so they are not visible to both the maintainers and the user.
Project wise I try to add at least one other person with git commit access to all my important tooling. For nix-update, it's currently @figsoda and @SuperSandro2000. If you have more maintainer suggestions, let me know. There is one open pull request waiting for feedback of the developer and one pull request marked as draft. Releases happen often after important features are added.
