From: "sefidel" <sefidel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lite-xl: 2.1.1 -> 2.1.3
Date: Fri, 09 Feb 2024 10:07:16 +0000
Message-ID: <277493.c1935646647@nixpkgs.nixlore.dev>
In-Reply-To: <277493@nixpkgs.nixlore.dev>
References: <277493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277493#issuecomment-1935646647
X-GitHub-Login: sefidel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but lite-xl builds/runs without agg

Seems like `v2.1.0` got rid of `agg` and `reproc`, I've removed those from `buildInputs`.
