From: "ghthor" <ghthor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tabby (ai coding assistant) segmentation fault
Date: Mon, 12 Aug 2024 14:36:15 +0000
Message-ID: <333538.c2284160950@nixpkgs.nixlore.dev>
In-Reply-To: <333538@nixpkgs.nixlore.dev>
References: <333538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333538#issuecomment-2284160950
X-GitHub-Login: ghthor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wsxiaoys reading up on tabby release, I see that tabby now supports an http API for the backend. I assume what you mean with your statement is to just configure the nixpkg to use that?

So questions about that;

1. just build tabby with cpu acceleration only?
1. how to control which GPU type gets used in the backend
    1. for instance I have both amd and nvidia gpus
    1. does that come down to configuration of the backend service (ollama, etc.)
