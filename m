From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rewind-ai: init at 1.5284-15284.1-dcd0176-20240504
Date: Thu, 06 Jun 2024 11:22:59 +0000
Message-ID: <315953.c2152101686@nixpkgs.nixlore.dev>
In-Reply-To: <315953@nixpkgs.nixlore.dev>
References: <315953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315953#issuecomment-2152101686
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot for the review and suggestions! I just have a question about the `xml_get()` part. Will calling that function make `curl` fetch that URL each time it's called, or will it use the initially set variable? I'm asking this since as described in the comment above, the `updateScript` has a very harsh limit on update checks, so ideally, we only ever want to fetch it once.
