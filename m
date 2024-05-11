From: "feathecutie" <feathecutie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tabby: 0.10.0 -> 0.11.0
Date: Sat, 11 May 2024 22:58:16 +0000
Message-ID: <310765.c2106051263@nixpkgs.nixlore.dev>
In-Reply-To: <310765@nixpkgs.nixlore.dev>
References: <310765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310765#issuecomment-2106051263
X-GitHub-Login: feathecutie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This segfaults by itself because of tabby's strict version requirements of `llama-cpp`, but seems to work absolutely perfectly in combination with https://github.com/NixOS/nixpkgs/pull/310743.
