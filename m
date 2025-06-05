From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jq: use testers.testVersion instead of versionCheckHook
Date: Thu, 05 Jun 2025 13:24:55 +0000
Message-ID: <414140.c2944313296@nixpkgs.nixlore.dev>
In-Reply-To: <414140@nixpkgs.nixlore.dev>
References: <414140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414140#issuecomment-2944313296
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Huh, i did not know `versionCheckHook`can't be used in bootstrap - is there any documentation about this limitation? And why did jq build completely fine on my machine if it supposedly breaks?

It was news to me too. When merging the update PR, I didn't think to build the stdenv tests either. I do hope we can update that version of env once we discover its provenance.
