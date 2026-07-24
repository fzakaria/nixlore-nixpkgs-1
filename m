From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Migrate from PCRE to PCRE2
Date: Fri, 24 Jul 2026 02:16:11 +0000
Message-ID: <356387.c5065488796@nixpkgs.nixlore.dev>
In-Reply-To: <356387@nixpkgs.nixlore.dev>
References: <356387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356387#issuecomment-5065488796
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@marius851000 and @SigmaSquadron - i validated that `openscenegraph.override { colladaSupport = true; }` builds when replacing `pcre` with `pcre2` in the `buildInputs`, but i couldn't validate the functionality... can you please check if `openmw` still works when you modify the source as i described? 🙇‍♂️
