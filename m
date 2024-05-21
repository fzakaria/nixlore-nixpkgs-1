From: "Redhawk18" <Redhawk18@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plexamp: 4.8.3 -> 4.10.1
Date: Tue, 21 May 2024 19:15:35 +0000
Message-ID: <310239.c2123282899@nixpkgs.nixlore.dev>
In-Reply-To: <310239@nixpkgs.nixlore.dev>
References: <310239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310239#issuecomment-2123282899
X-GitHub-Login: Redhawk18
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pr does not fix the problem with the update script, if you look in the blame of the `default.nix` you can see someone changed the `sha-512` to `hash` and did not update the script and mine has an upto date change log because changelog 54 lead to an older version. #313297
