From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper, bintools-wrapper: Improve hooks that run before invocation
Date: Mon, 23 Dec 2024 20:08:38 +0000
Message-ID: <366960.r2521098336@nixpkgs.nixlore.dev>
In-Reply-To: <366960@nixpkgs.nixlore.dev>
References: <366960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366960#pullrequestreview-2521098336
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The change to run before the logging makes a lot of sense to me.

The additional hook also makes sense to me, since it allows for mutation of the linker arguments. Doing the search on `post-link-hook` and seeing that it's used for codesigning on Darwin also clarifies its usecase and lets me feel assured that supporting two hooks is a worthwhile idea.

Reviewed-by: philiptaron <philiptaron@users.noreply.github.com>
