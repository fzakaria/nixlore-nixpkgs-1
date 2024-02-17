From: "jvanbruegge" <jvanbruegge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `isabelle build` fails when generating a document
Date: Sat, 17 Feb 2024 13:47:06 +0000
Message-ID: <289529.c1950200397@nixpkgs.nixlore.dev>
In-Reply-To: <289529@nixpkgs.nixlore.dev>
References: <289529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289529#issuecomment-1950200397
X-GitHub-Login: jvanbruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think removing the check alltogether would be fine too. The target file should always be writeable
