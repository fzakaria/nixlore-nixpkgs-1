From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: breakpad: src/common/module.cc:194:52: error: 'find_if' is not a member of 'std'
Date: Sun, 29 Dec 2024 04:43:34 +0000
Message-ID: <368994.c2564611395@nixpkgs.nixlore.dev>
In-Reply-To: <368994@nixpkgs.nixlore.dev>
References: <368994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368994#issuecomment-2564611395
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixed in https://github.com/google/breakpad/commit/898a997855168c0e6a689072fefba89246271a5d

seems like this package could get updated
[edit] or not. it is at the latest tag: https://chromium.googlesource.com/breakpad/breakpad
