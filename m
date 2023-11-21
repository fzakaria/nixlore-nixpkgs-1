From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrapNeovimUnstable: add appName option
Date: Tue, 21 Nov 2023 23:06:18 +0000
Message-ID: <268412.c1821837633@nixpkgs.nixlore.dev>
In-Reply-To: <268412@nixpkgs.nixlore.dev>
References: <268412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268412#issuecomment-1821837633
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is doable without patching nixpkgs so I would be of the opinion to keep the wrapper minimal and not special case this scenario. 
I do want to make it easier for users to build hermetic vs impure nvims since this is a recurring problem as seen here https://github.com/NixOS/nixpkgs/issues/177375 . So I think here the best would be to add a section in the documentation showing how to do that (your PR basically, maybe renaming pname too). Waht do you think ?
