From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: default to nodejs_20
Date: Wed, 22 Nov 2023 00:45:15 +0000
Message-ID: <262837.c1821916588@nixpkgs.nixlore.dev>
In-Reply-To: <262837@nixpkgs.nixlore.dev>
References: <262837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262837#issuecomment-1821916588
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, this would be a breaking change

Also given rebuild count for nodejs is >1k now, this should probably go to staging
