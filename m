From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: 0.3.5 -> 0.3.8
Date: Fri, 30 Aug 2024 16:55:02 +0000
Message-ID: <336964.c2321970499@nixpkgs.nixlore.dev>
In-Reply-To: <336964@nixpkgs.nixlore.dev>
References: <336964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336964#issuecomment-2321970499
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure seems to be in the check phase due to not having a GPU to load the relevant models. Not sure how this was handled in the past.
