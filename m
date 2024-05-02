From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] notmuch: install the vim plugin
Date: Thu, 02 May 2024 09:56:56 +0000
Message-ID: <308348.c2090065818@nixpkgs.nixlore.dev>
In-Reply-To: <308348@nixpkgs.nixlore.dev>
References: <308348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308348#issuecomment-2090065818
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> Can I ask why does this need to be in a separate commit?

IMO it makes the changes to the expression laid out better, and easier to review, both in the far and the near future. It really is a change independent from the other changes.
