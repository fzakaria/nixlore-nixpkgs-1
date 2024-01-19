From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes-helm: use version from k8s.io/client-go - fixes #277657
Date: Fri, 19 Jan 2024 15:54:28 +0000
Message-ID: <281839.c1900671496@nixpkgs.nixlore.dev>
In-Reply-To: <281839@nixpkgs.nixlore.dev>
References: <281839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281839#issuecomment-1900671496
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream chooses the version from the version of their pinned `k8s.io/client-go` library, and this does not necessarily match whatever kubectl version happens to be in nixpkgs at the time. This can and will break unexpectedly for users when this assumption does not hold.
