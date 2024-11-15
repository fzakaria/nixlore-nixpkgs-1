From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nodePackages_latest.nodejs
Date: Fri, 15 Nov 2024 08:18:36 +0000
Message-ID: <355919.c2478206313@nixpkgs.nixlore.dev>
In-Reply-To: <355919@nixpkgs.nixlore.dev>
References: <355919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355919#issuecomment-2478206313
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well this patch does not apply. [JohnRTitor@24c5cc0](https://github.com/JohnRTitor/nixpkgs/commit/24c5cc0adbf278652bdbf5695674f824f7f20c23)

Ah right, my bad, that commit didn't make it into 23.2.0.
I reckon we have this test disabled on macOS, the comment says it's sandbox related: https://github.com/NixOS/nixpkgs/blob/4f93e624c544fb86e60cba7620c0d29083258809/pkgs/development/web/nodejs/nodejs.nix#L312-L314

In any case, we should probably amend the Node.js test to not fail on `EACCES`
