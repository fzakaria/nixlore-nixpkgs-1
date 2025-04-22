From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: monit: Hash mismatch
Date: Tue, 22 Apr 2025 21:45:20 +0000
Message-ID: <400936.c2822550683@nixpkgs.nixlore.dev>
In-Reply-To: <400936@nixpkgs.nixlore.dev>
References: <400936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/400936#issuecomment-2822550683
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There does seem to be actual (minor) differences in the tarballs between those versions.

Found a version that does match the hash on https://fossies.org/linux/privat/monit-5.35.0.tar.gz/index_tp.html , and i *think* the previous 5.35.0 was made off https://bitbucket.org/tildeslash/monit/commits/978dc0e7564caa914bcf38f8ebba13c65ff9339e ? So yeah, I assume the maintainer just updated the tag instead of making a 5.35.1?
