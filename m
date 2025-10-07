From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docuseal: init at 2.1.7
Date: Tue, 07 Oct 2025 00:47:18 +0000
Message-ID: <266880.r3307933949@nixpkgs.nixlore.dev>
In-Reply-To: <266880@nixpkgs.nixlore.dev>
References: <266880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266880#pullrequestreview-3307933949
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Re: the let binding

I think there shouldn't be an issue putting these attributes in the `stdenv.mkDerivation` 
call and then use the `finalAttrs` pattern to reference them. 

Subpackages can be placed within derivation builder attributes and don't have to be scoped with let. 

I have not integration tested these changes, so this review doesn't deal with that.
