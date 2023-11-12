From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: CA fixes
Date: Sun, 12 Nov 2023 19:27:35 +0000
Message-ID: <261571.c1807217005@nixpkgs.nixlore.dev>
In-Reply-To: <261571@nixpkgs.nixlore.dev>
References: <261571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261571#issuecomment-1807217005
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It feels a little weird to change `isStorePath` to me because placeholders are not store paths. Should we perhaps make a new predicate instead?
