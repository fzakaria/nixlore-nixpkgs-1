From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] postgresql: more cleanup
Date: Sat, 30 Mar 2024 12:34:11 +0000
Message-ID: <293996.c2028039731@nixpkgs.nixlore.dev>
In-Reply-To: <293996@nixpkgs.nixlore.dev>
References: <293996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293996#issuecomment-2028039731
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please note that the commit pkgsMusl.postgresql: run all regression tests will not stay as it is right now, the upstream discussion has evolved a lot further. This is likely to be fixed in all stable versions, so might be solved with the next minor release updates.

The fix has been merged and will be in the next set of minor releases in May. Thus, I changed the commit here into a TODO to remove the disabling of those tests after the next release cycle.
