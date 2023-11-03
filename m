From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] darwin.stdenv: use CoreFoundation instead of CF
Date: Fri, 03 Nov 2023 13:34:35 +0000
Message-ID: <265102.c1792446630@nixpkgs.nixlore.dev>
In-Reply-To: <265102@nixpkgs.nixlore.dev>
References: <265102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265102#issuecomment-1792446630
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> you suggest to rebuild darwin stdenv in `staging-next`?

Yes. This is the CoreFoundation change I’ve been discussing in the staging channel on Matrix. @K900 suggested I should probably submit it now if I don’t expect more stdenv rebuilds.
