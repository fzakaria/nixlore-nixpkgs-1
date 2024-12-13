From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-cloudwatch-agent: let users specify configuration file paths
Date: Fri, 13 Dec 2024 17:51:21 +0000
Message-ID: <358559.c2541962528@nixpkgs.nixlore.dev>
In-Reply-To: <358559@nixpkgs.nixlore.dev>
References: <358559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358559#issuecomment-2541962528
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm since all checks passed and it still didn't request a review, might be because the input derivation for the package didn't change and NixOS modules don't actually care about the `meta` attribute (or at least OfBorg doesn't check it).
