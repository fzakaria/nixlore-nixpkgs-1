From: "the-furry-hubofeverything" <the-furry-hubofeverything@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blender: allow functional declaration within withPackages
Date: Mon, 30 Oct 2023 23:36:11 +0000
Message-ID: <264292.c1786208065@nixpkgs.nixlore.dev>
In-Reply-To: <264292@nixpkgs.nixlore.dev>
References: <264292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264292#issuecomment-1786208065
X-GitHub-Login: the-furry-hubofeverything
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pbsds nits picked

Followed @K900's advice and made `blender.withPackages` backwards compatible with `blender-with-packages`. All functionality is preserved... I think.

This would no longer be a breaking change, but `blender-with-packages` will be deprecated.
