From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zfs: build pyzfs Python module
Date: Thu, 30 Apr 2026 15:08:28 +0000
Message-ID: <293135.c4353654505@nixpkgs.nixlore.dev>
In-Reply-To: <293135@nixpkgs.nixlore.dev>
References: <293135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293135#issuecomment-4353654505
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If pyzfs needs to match the system zfs version, then you'll need to consider that we support multiple zfs versions. This means we'll need a matrix of python and zfs versions, which this currently doesn't support. I'm not opposed to extending the zfs package as-is, even if python won't need the other bits.
