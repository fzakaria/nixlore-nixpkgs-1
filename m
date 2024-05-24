From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setup-hooks/strip: uniqify files by inode number before stripping
Date: Fri, 24 May 2024 14:32:47 +0000
Message-ID: <314175.c2129675094@nixpkgs.nixlore.dev>
In-Reply-To: <314175@nixpkgs.nixlore.dev>
References: <314175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314175#issuecomment-2129675094
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mesa changes are going to need to go through staging anyway, and this does fix the root cause as also suggested.

However, fixing Mesa might be easier to review. I'll investigate, we should quite possibly do both anyway.
