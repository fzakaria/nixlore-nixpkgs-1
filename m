From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kanidm: rename options to match upstream nomenclature
Date: Wed, 25 Dec 2024 15:48:29 +0000
Message-ID: <359870.c2561934570@nixpkgs.nixlore.dev>
In-Reply-To: <359870@nixpkgs.nixlore.dev>
References: <359870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359870#issuecomment-2561934570
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

True, we don't need to change them. I agree that the fact that this change would be breaking is far from optimal - still I wanted to give the option to do this if the current wording is too confusing.

I'll convert this to a draft and maybe we can revisit this at a later time if there is ever something else in kanidm that requires us to a breaking change. Then we can maybe piggyback this on top without causing an additional breakage.
