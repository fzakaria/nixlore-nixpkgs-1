From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] gettext: adopt and update
Date: Mon, 06 May 2024 00:49:32 +0000
Message-ID: <299647.c2095027963@nixpkgs.nixlore.dev>
In-Reply-To: <299647@nixpkgs.nixlore.dev>
References: <299647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299647#issuecomment-2095027963
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m pretty sure this will be needed for the clang 18 update on Darwin. The current version of gettext is replacing `m4/extern-inline.m4` from gnulib with a version from 2013 that doesn’t work with clang 18. According to recent changelogs, gettext has fixed for building on macOS. Hopefully that’s referring to the issue I’m encountering with GNU stuff and clang 18.
