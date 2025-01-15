From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: apply eventfd free patch
Date: Wed, 15 Jan 2025 18:55:22 +0000
Message-ID: <373692.c2593711673@nixpkgs.nixlore.dev>
In-Reply-To: <373692@nixpkgs.nixlore.dev>
References: <373692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373692#issuecomment-2593711673
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think patching `nix` ahead of `staging` is a great idea. We did the same in our CI. Though its hard to say what else this will impact.
