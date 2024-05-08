From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awscli: sync with botocore
Date: Wed, 08 May 2024 15:24:12 +0000
Message-ID: <310068.c2100837256@nixpkgs.nixlore.dev>
In-Reply-To: <310068@nixpkgs.nixlore.dev>
References: <310068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310068#issuecomment-2100837256
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It sounds good to introduce an assert.
Since botocore and awscli(v1) have been using the same versioning for a long time, I think it is better to set the version dynamically.
