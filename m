From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kyverno-chainsaw: init at 0.1.7
Date: Thu, 29 Feb 2024 08:45:28 +0000
Message-ID: <292144.r1908283689@nixpkgs.nixlore.dev>
In-Reply-To: <292144@nixpkgs.nixlore.dev>
References: <292144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292144#pullrequestreview-1908283689
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

As [0.1.7](https://github.com/kyverno/chainsaw/releases/tag/v0.1.7) was released recently, would you be willing to update this PR accordingly, @Sanskarzz?

Note, that tests seem to fail, possibly due to this package providing `version.BuildVersion` in the `ldflags`?
