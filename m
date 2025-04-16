From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darktable: remove unused libsoup_2_4 dependency
Date: Wed, 16 Apr 2025 07:20:20 +0000
Message-ID: <399086.r2771426291@nixpkgs.nixlore.dev>
In-Reply-To: <399086@nixpkgs.nixlore.dev>
References: <399086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399086#pullrequestreview-2771426291
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good, it was removed upstream in https://github.com/darktable-org/darktable/commit/39a47f6aa1780fb1fcb6f95130802acadbdfbe59.

Still depends on `libsoup_2_4` through `osm-gps-map` but that is orthogonal to this change. Do not see other obvious libsoup dependency in the expression.

Did not test but would expect this to work.

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
