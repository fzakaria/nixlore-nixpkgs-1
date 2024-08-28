From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add function to generate a config file with out of band values
Date: Wed, 28 Aug 2024 17:34:32 +0000
Message-ID: <328472.r2266889234@nixpkgs.nixlore.dev>
In-Reply-To: <328472@nixpkgs.nixlore.dev>
References: <328472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328472#pullrequestreview-2266889234
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I find this difficult to review, and not just because of the parts that ought to be separate PRs. I don't have a clear understanding of:

- Why we need this
- Why it's so complex
- Why it has to add options to systemd services
- How this is better than what we already do

I think this needs a design document, bordering on the scale of an RFC, to define its motivation, design, and consideration of alternatives.
