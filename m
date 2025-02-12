From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/66] nixos/*: fix markdown link formatting
Date: Wed, 12 Feb 2025 19:38:17 +0000
Message-ID: <381524.c2654677534@nixpkgs.nixlore.dev>
In-Reply-To: <381524@nixpkgs.nixlore.dev>
References: <381524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381524#issuecomment-2654677534
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did everything as separate commits because that makes more sense logically, since I want each commit to be an atomic unit of work(in this case, one changed module per commit, aside from the prometheus exporters commit, which affects both prometheus exporters in this PR). Also, that makes it easier for a maintainer to double-check my work on their module, since they can just go to the relevant commit.
