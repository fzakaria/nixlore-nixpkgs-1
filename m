From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssh: disable memlocking when building with PAM support
Date: Wed, 28 May 2025 14:43:34 +0000
Message-ID: <411653.r2875391303@nixpkgs.nixlore.dev>
In-Reply-To: <411653@nixpkgs.nixlore.dev>
References: <411653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411653#pullrequestreview-2875391303
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Yeah, I read the linked docs and this sounds reasonable. I do believe in the mlock approach in general. I hope that upstream figures out how to make it work.

Reviewed-by: philiptaron <philiptaron@users.noreply.github.com>
