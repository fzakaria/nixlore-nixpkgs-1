From: "kd2hbv" <kd2hbv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] citrix_workspace: 23.11.0.82 -> 24.2.0.65; remove EOL versions
Date: Tue, 12 Mar 2024 14:42:28 +0000
Message-ID: <294920.c1991814303@nixpkgs.nixlore.dev>
In-Reply-To: <294920@nixpkgs.nixlore.dev>
References: <294920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294920#issuecomment-1991814303
X-GitHub-Login: kd2hbv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eclairevoyant: Could you consider making the following changes as well?  I don't want to submit a conflicting pull request.

**citrix-workspace/sources.nix**
  - Line 11-14 comment block: We could add a link to the deprecated feature matrix https://docs.citrix.com/en-us/citrix-workspace-app-for-linux/deprecation.
  - Line 67: Although the product-lifecycle URL given here still works, we should probably update it to https://www.citrix.com/support/product-lifecycle/workspace-app.html.

 **citrix-workspace/default.nix**
  - Line 16: product-lifecycle URL update same as above.
