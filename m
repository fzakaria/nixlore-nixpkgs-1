From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdf5: refactor to reduce downstream closure size
Date: Tue, 16 Jan 2024 12:08:23 +0000
Message-ID: <277224.r1823181136@nixpkgs.nixlore.dev>
In-Reply-To: <277224@nixpkgs.nixlore.dev>
References: <277224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277224#pullrequestreview-1823181136
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The names of the tools in the bin output are appended with `-shared`: e.g. `h5ls-shared`.
This was already broken before, but no one noticed because there was the corresponding static binary without shared next to it.
Can we please fix the names of the tools?

Looks good otherwise.
