From: "steve-chavez" <steve-chavez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresqlPackages.pg_net: 0.16.0 -> 0.18.0
Date: Tue, 15 Jul 2025 04:18:57 +0000
Message-ID: <422848.c3071833889@nixpkgs.nixlore.dev>
In-Reply-To: <422848@nixpkgs.nixlore.dev>
References: <422848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422848#issuecomment-3071833889
X-GitHub-Login: steve-chavez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @steve-chavez could you have a look at multiple issues regarding pg_net + pg 18 here?

@wolfgangwalther Thanks for the ping and the clear errors! Issues are solved now:

> We currently need -Wno-error=missing-variable-declarations (for the error see the commit message of the 2nd commit).

Fixed on https://github.com/supabase/pg_net/commit/73fb61968c17a419d1b4a6392358a592f9f5cd97.

> Build failure on Darwin, see the error logs in the collapsed details in https://github.com/NixOS/nixpkgs/pull/422848#issuecomment-3041256269

Fixed on https://github.com/supabase/pg_net/commit/3404484cf01b59ff2fca3daa90ef0ed416723811

These are released on https://github.com/supabase/pg_net/releases/tag/v0.19.1
