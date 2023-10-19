From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/top-level: fail more helpfully on forbidden dependencies
Date: Thu, 19 Oct 2023 11:55:45 +0000
Message-ID: <262047.r1687492784@nixpkgs.nixlore.dev>
In-Reply-To: <262047@nixpkgs.nixlore.dev>
References: <262047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262047#pullrequestreview-1687492784
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This should most definitely come with tests, consider that this is rather complicated code that's easy to get wrong because of its many requirements.
