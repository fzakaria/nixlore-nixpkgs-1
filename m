From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peertube-viewer: init at 1.8.6
Date: Fri, 13 Sep 2024 06:37:42 +0000
Message-ID: <286986.c2348145077@nixpkgs.nixlore.dev>
In-Reply-To: <286986@nixpkgs.nixlore.dev>
References: <286986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286986#issuecomment-2348145077
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> I added youtube-dl package to buildInputs, because of his comment.

The problem is that there is no youtube-dl dependency in sources to begin with. It uses mpv as a changeable default.

There is also a [note](https://docs.peertube-viewer.com/#peertube-viewer-and-peertube-viewer-rs), that `peertube-viewer-rs` and `peertube-viewer` are different packages due to some inconsistencies in cli and functionality – so it would probably be for the best to rename package itself.
