From: "apraga" <apraga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perlPackages.BioExtAlign: bug fix and add test
Date: Sat, 08 Feb 2025 23:57:34 +0000
Message-ID: <380488.c2645988212@nixpkgs.nixlore.dev>
In-Reply-To: <380488@nixpkgs.nixlore.dev>
References: <380488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380488#issuecomment-2645988212
X-GitHub-Login: apraga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GaetanLepage : `vep` was really hard to package and I just found out this dependency failed to compile on latest  Perl. This fix it and add test. Binary use is preserved. I know it's not python but a second pair of eyes would be great. thanks !
