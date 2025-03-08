From: "polygon" <polygon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] toolong: 1.4.0 -> 1.5.0
Date: Sat, 08 Mar 2025 14:34:12 +0000
Message-ID: <388011.r2669178701@nixpkgs.nixlore.dev>
In-Reply-To: <388011@nixpkgs.nixlore.dev>
References: <388011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388011#pullrequestreview-2669178701
X-GitHub-Login: polygon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The version update is fine. However, this fails to start for me (though that is also true for the version in nixpkgs already), likely due to https://github.com/NixOS/nixpkgs/issues/360671.

I've found this PR: https://github.com/Textualize/toolong/pull/63 and condensed the relevant parts into a patch which I uploaded here: https://github.com/polygon/nixpkgs/commit/e438c8e646477a27c22cd30133576def460c264d

This should apply right on top of your PR and fix the package. Could you possibly verify this and apply it to this PR?
