From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/redmine: Allow importing repositories at startup
Date: Wed, 09 Oct 2024 23:15:21 +0000
Message-ID: <347302.c2403602647@nixpkgs.nixlore.dev>
In-Reply-To: <347302@nixpkgs.nixlore.dev>
References: <347302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347302#issuecomment-2403602647
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

that would still be subject to the timeout limits

i am not sure but would moving the prestart stuff into it's own (oneshot) service be a good idea at this point?
