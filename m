From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchurl: don't prefer hashed mirrors by default
Date: Thu, 08 May 2025 19:51:10 +0000
Message-ID: <405149.c2864114721@nixpkgs.nixlore.dev>
In-Reply-To: <405149@nixpkgs.nixlore.dev>
References: <405149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405149#issuecomment-2864114721
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have some data that we used to grab from fastly, who handle the reverse proxying and caching for us.

Currently fetching that data is in limbo. We need to finish https://github.com/NixOS/infra/pull/388 on the infra side to make this data available again.
