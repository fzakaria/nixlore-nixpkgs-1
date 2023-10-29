From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/matter-server: init
Date: Sun, 29 Oct 2023 10:28:15 +0000
Message-ID: <264087.r1702931861@nixpkgs.nixlore.dev>
In-Reply-To: <264087@nixpkgs.nixlore.dev>
References: <264087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264087#pullrequestreview-1702931861
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did a first pass and things are looking pretty good already.

Can you get me some logs how python-matter-server 4.0 failed for you? This is something we need to investigate before home-assistant 2023.11.0 starts depending on it on November 1st.

And if you do a revert, the commit message should contain the reasoning behind the revert.
