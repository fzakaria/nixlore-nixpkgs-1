From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.11] bytecode-viewer: init at 2.12
Date: Thu, 11 Jan 2024 16:26:04 +0000
Message-ID: <280206.c1887523335@nixpkgs.nixlore.dev>
In-Reply-To: <280206@nixpkgs.nixlore.dev>
References: <280206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280206#issuecomment-1887523335
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ofborg still failing?

No, there just has been a long queue and such re-evals via `@ofborg eval` do not provide any feedback when they are still queued (something that could be improved, yes). 

All checks pass now :tada:
