From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lint on broken recursion structure
Date: Fri, 17 May 2024 12:13:01 +0000
Message-ID: <312345.c2117462050@nixpkgs.nixlore.dev>
In-Reply-To: <312345@nixpkgs.nixlore.dev>
References: <312345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312345#issuecomment-2117462050
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Why?~~ EDIT: makes sense as the first construct won't respect overrides.

Also, shouldn't we ensure all the builders support the `finalAttrs` pattern in the first place?
