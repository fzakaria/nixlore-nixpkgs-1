From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amule: fix build to use boost186
Date: Wed, 05 Feb 2025 20:42:13 +0000
Message-ID: <379098.c2637980422@nixpkgs.nixlore.dev>
In-Reply-To: <379098@nixpkgs.nixlore.dev>
References: <379098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379098#issuecomment-2637980422
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Presumably yes. The fix only touches one file, and the most recent commit to touch it before that came before the tag. https://github.com/amule-project/amule/commits/master/src/LibSocketAsio.cpp
