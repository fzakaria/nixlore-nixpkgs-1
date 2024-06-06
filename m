From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rewind-ai: init at 1.5284-15284.1-dcd0176-20240504
Date: Thu, 06 Jun 2024 11:42:24 +0000
Message-ID: <315953.c2152168993@nixpkgs.nixlore.dev>
In-Reply-To: <315953@nixpkgs.nixlore.dev>
References: <315953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315953#issuecomment-2152168993
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks a lot for the review and suggestions! I just have a question about the `xml_get()` part. Will calling that function make `curl` fetch that URL each time it's called, or will it use the initially set variable?

it will use the set variable so curl is only called once.
