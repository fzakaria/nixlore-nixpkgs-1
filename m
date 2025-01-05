From: "imrejonk" <imrejonk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python312Packages.msgspec
Date: Sun, 05 Jan 2025 16:03:04 +0000
Message-ID: <369958.c2571673115@nixpkgs.nixlore.dev>
In-Reply-To: <369958@nixpkgs.nixlore.dev>
References: <369958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369958#issuecomment-2571673115
X-GitHub-Login: imrejonk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda thanks for the hint. Here are the fixes you're referring to: [pikepdf](https://github.com/NixOS/nixpkgs/pull/141590/files#diff-caabc552dac902d18e40e5d61bb95ef8e9eed70af9672751c8cc3d6109b7a0a3) and [ccache](https://github.com/NixOS/nixpkgs/pull/316558/files).
