From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] screen: fix the use of strncpy when using -X
Date: Tue, 25 Feb 2025 01:23:43 +0000
Message-ID: <384846.r2638869871@nixpkgs.nixlore.dev>
In-Reply-To: <384846@nixpkgs.nixlore.dev>
References: <384846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384846#pullrequestreview-2638869871
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. tested on x64 linux and works fine and when given too large input fails gracefully with message.

Reviewed-by: paparodeo <paparodeo@users.noreply.github.com>
