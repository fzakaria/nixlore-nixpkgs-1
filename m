From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mautrix-meta: init at 0.2.0
Date: Sun, 31 Mar 2024 14:19:01 +0000
Message-ID: <296718.r1970253198@nixpkgs.nixlore.dev>
In-Reply-To: <296718@nixpkgs.nixlore.dev>
References: <296718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296718#pullrequestreview-1970253198
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've updated to this version and it seems to work.

The main difference is other than the comments left here I'm using https://github.com/mautrix/meta/commit/61f9c3985d2025d3dd89a8ee4a8a9e95e2961c81 as it seems to improve backfill.

I'm also still generating the registration externally for reasons described elsewhere.
