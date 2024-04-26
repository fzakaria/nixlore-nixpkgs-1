From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-cli: Add extension azure-devops
Date: Fri, 26 Apr 2024 18:48:32 +0000
Message-ID: <306408.c2079950058@nixpkgs.nixlore.dev>
In-Reply-To: <306408@nixpkgs.nixlore.dev>
References: <306408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306408#issuecomment-2079950058
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@obreitwi Thanks for your PR, missed that when opening https://github.com/NixOS/nixpkgs/pull/306986. Would love to get your review on that PR.

The `azure-devops` extension has external dependencies and thus can't be placed in the file with generated extensions. The infrastructure to package such extension is part of https://github.com/NixOS/nixpkgs/pull/306986.
