From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coq: fix hompage url
Date: Thu, 02 Nov 2023 13:44:09 +0000
Message-ID: <264982.c1790763998@nixpkgs.nixlore.dev>
In-Reply-To: <264982@nixpkgs.nixlore.dev>
References: <264982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264982#issuecomment-1790763998
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM. Looks like a lot of other homepages can be upgraded to https as well. Is this worth automating? I imagine finding dead links and monitoring redirects could be useful.

You can already find broken/outdated likes on repology: https://repology.org/repository/nix_unstable/problems 
Of course an automated system inside nixpkgs migth be still helpful
