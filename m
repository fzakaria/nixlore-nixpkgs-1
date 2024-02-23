From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.uloco.theme-bluloco-light: init at 3.7.3
Date: Fri, 23 Feb 2024 18:52:49 +0000
Message-ID: <282293.r1898740214@nixpkgs.nixlore.dev>
In-Reply-To: <282293@nixpkgs.nixlore.dev>
References: <282293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282293#pullrequestreview-1898740214
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hello,

Thank you for your contribution.

I've noticed that the `postInstall` attribute is positioned after the `meta` attribute. While I regret asking for revisions here, primarily because there isn't a clear rule or consensus regarding the ordering of attributes in `uloco.theme-bluloco-light`, and acknowledging that such preferences can be subjective, I believe that striving for consistency justifies a request for change.

Would you mind reviewing the order of the other attributes and aligning your addition accordingly? As a guideline, the `meta` attribute is typically placed at the end.

Thank you for your understanding and cooperation.
