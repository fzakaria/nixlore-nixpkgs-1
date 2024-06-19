From: "j-baker" <j-baker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: .inputDerivation broken for __structuredAttrs derivations
Date: Wed, 19 Jun 2024 17:23:16 +0000
Message-ID: <321005.c2179206808@nixpkgs.nixlore.dev>
In-Reply-To: <321005@nixpkgs.nixlore.dev>
References: <321005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321005#issuecomment-2179206808
X-GitHub-Login: j-baker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting - that approach changes the code to use structuredAttrs. it might just be simpler to unset structuredAttrs in the override (or otherwise, to always set structuredattrs). No specific need to use structuredattrs for this bit only.
