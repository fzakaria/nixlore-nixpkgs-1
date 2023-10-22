From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: go-mockery is not overridable because of rec attrset
Date: Sun, 22 Oct 2023 12:59:20 +0000
Message-ID: <262237.c1774089096@nixpkgs.nixlore.dev>
In-Reply-To: <262237@nixpkgs.nixlore.dev>
References: <262237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262237#issuecomment-1774089096
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even with finalAttrs you would need to use overrideAttrs to update the FOD. closing as this is a common issue.
